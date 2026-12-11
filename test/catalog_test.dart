import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portafolio_app/bloc/logic.dart';
import 'package:portafolio_app/features/cases/featured_cases_section.dart';
import 'package:portafolio_app/features/catalog/data/portfolio_catalog.dart';
import 'package:portafolio_app/features/catalog/domain/catalog_entry.dart';
import 'package:portafolio_app/features/catalog/presentation/catalog_section.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

/// The only destinations confirmed for the catalog (DevGrullon Labs lives in
/// its own services section, not here).
const _verified = {
  'https://yellowflowers-58d52.web.app/',
  'https://testflight.apple.com/join/bW12NePJ',
  'https://testflight.apple.com/join/2DYkgW28',
  'https://eduplay-prod.web.app/',
  'https://prosystem-security.web.app/',
};

Iterable<CatalogLink> get _allLinks =>
    portfolioCatalog.expand((entry) => entry.links);

Future<CatalogController> _pumpCatalog(
  WidgetTester tester, {
  required Locale locale,
  required List<Uri> opened,
  bool withCases = false,
}) async {
  tester.view.physicalSize = const Size(1440, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final controller = CatalogController(
    openUrl: (uri) async {
      opened.add(uri);
      return true;
    },
  );
  addTearDown(controller.dispose);
  final logic = PortfolioLogic();
  addTearDown(logic.dispose);

  await tester.pumpWidget(
    ChangeNotifierProvider<PortfolioLogic>.value(
      value: logic,
      child: MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                if (withCases) FeaturedCasesSection(catalog: controller),
                CatalogSection(controller: controller),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return controller;
}

AppLocalizations _t(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(CatalogSection)));

void main() {
  group('catalog data', () {
    test('shows Amarillas, Finanzas Maestras and EduPlay first', () {
      expect(
        [
          for (final e in portfolioCatalog)
            if (e.featured) e.id,
        ],
        [CatalogId.amarillas, CatalogId.finanzasMaestras, CatalogId.eduPlay],
      );
    });

    test('uses only verified destinations, each once', () {
      final urls = [for (final link in _allLinks) link.url];
      expect(urls.toSet(), _verified);
      expect(urls.length, urls.toSet().length);
    });

    test('has no Play, beta, staging, console or unconfirmed links', () {
      expect(
        _allLinks.where(
          (l) =>
              l.kind == CatalogLinkKind.googlePlay ||
              l.kind == CatalogLinkKind.betaRequest,
        ),
        isEmpty,
      );
      for (final link in _allLinks) {
        final url = link.url!.toLowerCase();
        for (final banned in [
          'play.google',
          'barber',
          'creaciones',
          'baby',
          'staging',
          'console',
          'localhost',
          'api.',
          'devgrullonlabs',
        ]) {
          expect(url.contains(banned), isFalse, reason: '$url has $banned');
        }
      }
    });

    test('keeps web apps, TestFlight builds and websites distinct', () {
      CatalogLinkKind kindOf(String url) =>
          _allLinks.firstWhere((l) => l.url == url).kind;
      expect(
        kindOf('https://yellowflowers-58d52.web.app/'),
        CatalogLinkKind.webApp,
      );
      expect(
        kindOf('https://eduplay-prod.web.app/'),
        CatalogLinkKind.webApp,
      );
      expect(
        kindOf('https://testflight.apple.com/join/bW12NePJ'),
        CatalogLinkKind.testFlight,
      );
      expect(
        kindOf('https://testflight.apple.com/join/2DYkgW28'),
        CatalogLinkKind.testFlight,
      );
      expect(
        kindOf('https://prosystem-security.web.app/'),
        CatalogLinkKind.website,
      );
    });

    test('products without public access are in development', () {
      expect(catalogEntry(CatalogId.pomodoroFocus).inDevelopment, isTrue);
      expect(catalogEntry(CatalogId.fitMotiv).inDevelopment, isTrue);
    });
  });

  for (final locale in const [Locale('es'), Locale('en')]) {
    testWidgets('View all reveals the other projects (${locale.languageCode})',
        (tester) async {
      await _pumpCatalog(tester, locale: locale, opened: []);
      final t = _t(tester);

      expect(find.byType(CatalogCard), findsNWidgets(3));
      for (final name in [
        t.catalogNameAmarillas,
        t.catalogNameFinanzas,
        t.catalogNameEduPlay,
      ]) {
        expect(find.text(name), findsOneWidget);
      }
      expect(find.text(t.catalogNamePomodoro), findsNothing);

      await tester.tap(find.text(t.catalogViewAll));
      await tester.pumpAndSettle();
      expect(find.byType(CatalogCard), findsNWidgets(6));
      expect(find.text(t.catalogInDevelopment), findsNWidgets(2));
      expect(find.text(t.catalogLinkWebsite), findsOneWidget);

      await tester.ensureVisible(find.text(t.catalogViewLess));
      await tester.tap(find.text(t.catalogViewLess));
      await tester.pumpAndSettle();
      expect(find.byType(CatalogCard), findsNWidgets(3));
    });
  }

  testWidgets('Every catalog button opens its own destination', (
    tester,
  ) async {
    final opened = <Uri>[];
    await _pumpCatalog(tester, locale: const Locale('en'), opened: opened);
    final t = _t(tester);
    await tester.tap(find.text(t.catalogViewAll));
    await tester.pumpAndSettle();

    final buttons = find.byType(CatalogLinkButton);
    expect(buttons, findsNWidgets(_verified.length));
    for (var i = 0; i < _verified.length; i++) {
      await tester.ensureVisible(buttons.at(i));
      await tester.tap(buttons.at(i));
      await tester.pump();
    }
    expect(opened.map((u) => u.toString()).toSet(), _verified);
    expect(opened, hasLength(_verified.length));
  });

  testWidgets('Keyboard reaches View all and opens it', (tester) async {
    await _pumpCatalog(tester, locale: const Locale('es'), opened: []);
    final t = _t(tester);
    final viewAll = find.ancestor(
      of: find.text(t.catalogViewAll),
      matching: find.byType(TextButton),
    );

    var presses = 0;
    bool focused() {
      final node = FocusManager.instance.primaryFocus?.context;
      return node != null &&
          find
              .descendant(of: viewAll, matching: find.byWidget(node.widget))
              .evaluate()
              .isNotEmpty;
    }

    while (!focused() && presses < 20) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      presses++;
    }
    expect(focused(), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.byType(CatalogCard), findsNWidgets(6));

    // The next Tab reaches the first revealed action, not content above.
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    final next = FocusManager.instance.primaryFocus!.context!;
    final button = next.findAncestorWidgetOfExactType<CatalogLinkButton>();
    expect(button?.link.kind, CatalogLinkKind.website);
  });

  testWidgets('Case studies read access from the catalog', (tester) async {
    final opened = <Uri>[];
    final controller = await _pumpCatalog(
      tester,
      locale: const Locale('es'),
      opened: opened,
      withCases: true,
    );
    final t = _t(tester);

    // Finanzas Maestras: TestFlight access and a jump to its card.
    expect(find.text(t.catalogLinkTestFlight), findsWidgets);
    final tryButton = find.text(t.caseTryCta);
    expect(tryButton, findsOneWidget); // Pomodoro is in development.
    expect(find.text(t.catalogInDevelopment), findsOneWidget);

    // No destination is rendered twice on the page: cases link to their
    // catalog card instead of repeating its buttons.
    final urls = [
      for (final button in tester.widgetList<CatalogLinkButton>(
        find.byType(CatalogLinkButton),
      ))
        button.link.url,
    ];
    expect(urls, hasLength(4)); // Amarillas ×2, Finanzas Maestras, EduPlay.
    expect(urls.toSet(), hasLength(urls.length));

    await tester.ensureVisible(tryButton);
    await tester.tap(tryButton);
    await tester.pumpAndSettle();
    final card = controller.cardKeys[CatalogId.finanzasMaestras]!;
    final top = tester.getTopLeft(find.byKey(card)).dy;
    expect(top, greaterThanOrEqualTo(0));
    expect(top, lessThan(900));
    expect(opened, isEmpty);
  });
}
