// Browser regression for the recruiter deep link, run against a release
// build in real headless Chrome (fresh profile per configuration).
//
//   flutter build web --release
//   node test/browser/recruiter_deep_link.mjs [--web build/web] [--out dir]
//
// For ES/EN, 320/390 CSS px and 100%/130% browser text it opens
// /#/recruiters directly, reloads it, and uses the header recruiter link
// from the top of the page. After the page settles it measures the
// recruiter heading's real position: it must sit below the fixed header and
// inside the viewport, and the focused control must be on screen too.
// Needs Node >= 22 and Google Chrome. Exits 1 on any failure.
import { spawn } from 'node:child_process';
import { createServer } from 'node:http';
import { mkdir, mkdtemp, readFile, rm, writeFile } from 'node:fs/promises';
import { tmpdir } from 'node:os';
import { extname, join, normalize, resolve } from 'node:path';

const args = process.argv.slice(2);
const opt = (k, d) => {
  const i = args.indexOf(k);
  return i >= 0 ? args[i + 1] : d;
};
const webDir = resolve(opt('--web', 'build/web'));
const outDir = opt('--out', null);
const only = opt('--only', null); // e.g. es-320-1.3
const chromePath = opt(
  '--chrome',
  '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',
);

const HEADER_BOTTOM = 57; // kToolbarHeight (56) + 1 px border.
const TITLES = { es: 'Para reclutadores', en: 'For recruiters' };
const HEIGHTS = { 320: 568, 390: 844 };
const STABLE_FRAMES = 45;
const SETTLE_TIMEOUT_MS = 20000;

const types = {
  '.html': 'text/html', '.js': 'text/javascript', '.mjs': 'text/javascript',
  '.json': 'application/json', '.wasm': 'application/wasm',
  '.png': 'image/png', '.webp': 'image/webp', '.jpeg': 'image/jpeg',
  '.jpg': 'image/jpeg', '.otf': 'font/otf', '.ttf': 'font/ttf',
  '.css': 'text/css', '.pdf': 'application/pdf', '.mp4': 'video/mp4',
};
const server = createServer(async (req, res) => {
  let p = decodeURIComponent(new URL(req.url, 'http://x').pathname);
  if (p.endsWith('/')) p += 'index.html';
  const file = join(webDir, normalize(p));
  try {
    const body = await readFile(file);
    res.writeHead(200, { 'content-type': types[extname(file)] ?? 'application/octet-stream' });
    res.end(body);
  } catch {
    res.writeHead(200, { 'content-type': 'text/html' });
    res.end(await readFile(join(webDir, 'index.html')));
  }
}).listen(0);
const origin = `http://127.0.0.1:${server.address().port}`;

async function openBrowser({ lang, scale }) {
  const profile = await mkdtemp(join(tmpdir(), 'recruiter-qa-'));
  await mkdir(join(profile, 'Default'), { recursive: true });
  await writeFile(
    join(profile, 'Default', 'Preferences'),
    JSON.stringify({ webkit: { webprefs: { default_font_size: Math.round(16 * scale) } } }),
  );
  const accept = lang === 'en' ? 'en-US,en' : 'es-ES,es';
  const chrome = spawn(chromePath, [
    '--headless=new', '--remote-debugging-port=0', `--user-data-dir=${profile}`,
    `--lang=${accept.split(',')[0]}`, `--accept-lang=${accept}`,
    '--no-first-run', '--hide-scrollbars', '--disable-gpu', 'about:blank',
  ], { stdio: ['ignore', 'ignore', 'pipe'] });
  const wsUrl = await new Promise((ok, fail) => {
    let buf = '';
    chrome.stderr.on('data', (d) => {
      buf += d;
      const m = buf.match(/ws:\/\/[^\s]+/);
      if (m) ok(m[0]);
    });
    setTimeout(() => fail(new Error('Chrome did not start')), 20000);
  });
  const port = new URL(wsUrl).port;
  const targets = await (await fetch(`http://127.0.0.1:${port}/json/list`)).json();
  const ws = new WebSocket(targets.find((t) => t.type === 'page').webSocketDebuggerUrl);
  await new Promise((r) => ws.addEventListener('open', r));
  let id = 0;
  const pending = new Map();
  const waiters = [];
  ws.addEventListener('message', (e) => {
    const m = JSON.parse(e.data);
    if (m.id && pending.has(m.id)) {
      pending.get(m.id)(m);
      pending.delete(m.id);
    }
    if (m.method) {
      for (const w of waiters.splice(0)) {
        if (w.method === m.method) w.ok(m); else waiters.push(w);
      }
    }
  });
  const send = (method, params = {}) => new Promise((r) => {
    const i = ++id;
    pending.set(i, r);
    ws.send(JSON.stringify({ id: i, method, params }));
  });
  const once = (method) => new Promise((ok) => waiters.push({ method, ok }));
  const evaluate = async (expression) => (await send('Runtime.evaluate', {
    expression, returnByValue: true, awaitPromise: true,
  })).result?.result?.value;
  await send('Page.enable');
  await send('Runtime.enable');
  const close = async () => {
    ws.close();
    chrome.kill();
    await rm(profile, { recursive: true, force: true }).catch(() => {});
  };
  return { send, once, evaluate, close };
}

// Waits for the Flutter view, then turns on the semantics tree so headings
// and buttons have DOM nodes with real positions.
const enableSemantics = `(async () => {
  const t0 = performance.now();
  while (performance.now() - t0 < ${SETTLE_TIMEOUT_MS}) {
    const p = document.querySelector('flt-semantics-placeholder');
    if (p) { p.click(); return true; }
    if (document.querySelector('flt-semantics')) return true;
    await new Promise((r) => requestAnimationFrame(r));
  }
  return false;
})()`;

// Resolves once the heading's rectangle has not changed for STABLE_FRAMES
// consecutive animation frames (and web fonts are ready), then reports it
// along with the focused element's rectangle.
const measure = (title) => `(async () => {
  const want = ${JSON.stringify(title)};
  const find = () => [...document.querySelectorAll('flt-semantics, [role=heading], h1, h2, h3, h4, h5, h6')]
    .find((n) => (n.getAttribute('role') === 'heading' || /^H[1-6]$/.test(n.tagName)) &&
      ((n.getAttribute('aria-label') || n.textContent || '').trim() === want));
  await document.fonts.ready;
  let last = '', stable = 0, rect = null;
  const t0 = performance.now();
  while (performance.now() - t0 < ${SETTLE_TIMEOUT_MS} && stable < ${STABLE_FRAMES}) {
    await new Promise((r) => requestAnimationFrame(r));
    const n = find();
    rect = n ? n.getBoundingClientRect() : null;
    const key = rect ? [rect.top, rect.bottom].map(Math.round).join(',') : 'none';
    stable = key === last ? stable + 1 : 0;
    last = key;
  }
  const a = document.activeElement;
  const ar = a && a !== document.body ? a.getBoundingClientRect() : null;
  return {
    settled: stable >= ${STABLE_FRAMES},
    heading: rect && { top: rect.top, bottom: rect.bottom },
    active: ar && {
      label: (a.getAttribute('aria-label') || a.textContent || '').trim().slice(0, 40),
      top: ar.top, bottom: ar.bottom,
    },
    viewport: innerHeight,
    hash: location.hash,
  };
})()`;

function check(result, height) {
  const problems = [];
  if (!result.settled) problems.push('page did not settle');
  if (!result.heading) {
    problems.push('recruiter heading not found');
  } else {
    if (result.heading.top < HEADER_BOTTOM - 0.5) problems.push(`heading top ${result.heading.top.toFixed(1)} is under the fixed header`);
    if (result.heading.bottom > height + 0.5) problems.push(`heading bottom ${result.heading.bottom.toFixed(1)} is below the viewport`);
  }
  if (result.active) {
    if (result.active.top < HEADER_BOTTOM - 0.5 || result.active.bottom > height + 0.5) {
      problems.push(`focused "${result.active.label}" is off screen (${result.active.top.toFixed(1)}–${result.active.bottom.toFixed(1)})`);
    }
  }
  return problems;
}

async function shoot(page, name) {
  if (!outDir) return;
  await mkdir(outDir, { recursive: true });
  const r = await page.send('Page.captureScreenshot', { format: 'png' });
  await writeFile(join(outDir, `${name}.png`), Buffer.from(r.result.data, 'base64'));
}

async function load(page, url) {
  const loaded = page.once('Page.loadEventFired');
  await page.send('Page.navigate', { url });
  await loaded;
  if (!(await page.evaluate(enableSemantics))) throw new Error('Flutter did not start');
}

async function clickRecruiterLink(page, title) {
  const point = await page.evaluate(`(() => {
    const want = ${JSON.stringify(title)};
    const n = [...document.querySelectorAll('flt-semantics')].find((e) =>
      e.getAttribute('role') === 'button' &&
      (e.getAttribute('aria-label') || e.textContent || '').trim() === want &&
      e.getBoundingClientRect().top < ${HEADER_BOTTOM});
    if (!n) return null;
    const r = n.getBoundingClientRect();
    return { x: r.x + r.width / 2, y: r.y + r.height / 2 };
  })()`);
  if (!point) throw new Error('header recruiter link not found');
  for (const type of ['mousePressed', 'mouseReleased']) {
    await page.send('Input.dispatchMouseEvent', { type, x: point.x, y: point.y, button: 'left', clickCount: 1 });
  }
}

const rows = [];
let failed = 0;
for (const lang of ['es', 'en']) {
  for (const width of [320, 390]) {
    for (const scale of [1.3, 1]) {
      if (only && only !== `${lang}-${width}-${scale}`) continue;
      const height = HEIGHTS[width];
      const title = TITLES[lang];
      const page = await openBrowser({ lang, scale });
      try {
        await page.send('Emulation.setDeviceMetricsOverride', {
          width, height, deviceScaleFactor: 1, mobile: true,
        });
        const label = `${lang}-${width}-${scale}`;
        const step = (s) => console.log(`  ${label}: ${s}`);

        step('direct');
        await load(page, `${origin}/#/recruiters`);
        step('measure direct');
        const direct = await page.evaluate(measure(title));
        await shoot(page, `${label}-direct`);

        step('reload');
        const reloaded = page.once('Page.loadEventFired');
        await page.send('Page.reload', { ignoreCache: false });
        await reloaded;
        await page.evaluate(enableSemantics);
        const reload = await page.evaluate(measure(title));
        await shoot(page, `${label}-reload`);

        step('link');
        // A query string forces a real navigation (a bare hash change would
        // not reload the page).
        await load(page, `${origin}/?from=top#/`);
        await page.evaluate(measure(title)); // let the home page settle first
        await clickRecruiterLink(page, title);
        const link = await page.evaluate(measure(title));
        await shoot(page, `${label}-link`);

        for (const [mode, result] of [['direct', direct], ['reload', reload], ['link', link]]) {
          const problems = check(result, height);
          if (problems.length) failed++;
          console.log(label, mode, JSON.stringify(result), problems.join('; ') || 'PASS');
          rows.push({
            config: label, mode,
            heading: result.heading ? `${result.heading.top.toFixed(0)}–${result.heading.bottom.toFixed(0)}` : '—',
            focus: result.active ? `${result.active.label} @${result.active.top.toFixed(0)}` : '—',
            result: problems.length ? `FAIL: ${problems.join('; ')}` : 'PASS',
          });
        }
      } catch (error) {
        failed++;
        rows.push({ config: `${lang}-${width}-${scale}`, mode: 'all', heading: '—', focus: '—', result: `FAIL: ${error.message}` });
      } finally {
        await page.close();
      }
    }
  }
}
server.close();
console.table(rows);
console.log(failed ? `${failed} check(s) failed` : 'All recruiter deep-link checks passed');
process.exit(failed ? 1 : 0);
