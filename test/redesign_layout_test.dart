import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portafolio_app/bloc/logic.dart';
import 'package:portafolio_app/features/about_me/page/about_page.dart';
import 'package:portafolio_app/features/cases/featured_cases_section.dart';
import 'package:portafolio_app/features/catalog/presentation/catalog_section.dart';
import 'package:portafolio_app/features/home_page.dart';
import 'package:portafolio_app/features/projects/widgets/labs_section.dart';
import 'package:portafolio_app/features/services/page/services_page.dart';
import 'package:portafolio_app/features/services/widgets/tech.dart';
import 'package:portafolio_app/features/testimonials/domain/testimonial.dart';
import 'package:portafolio_app/features/testimonials/domain/testimonial_repository.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:portafolio_app/utils/language/language_provider.dart';
import 'package:portafolio_app/utils/theme_switcher/theme_switcher_bloc.dart';
import 'package:portafolio_app/utils/widgets/app_screenshot.dart';
import 'package:provider/provider.dart';

class _RecordingLogic extends PortfolioLogic {
  final whatsApp = <String>[];

  @override
  Future<bool> launchWhatsApp(String message) async {
    whatsApp.add(message);
    return true;
  }
}

class _EmptyTestimonials implements TestimonialRepository {
  const _EmptyTestimonials();

  @override
  Stream<List<Testimonial>> watchApproved() => const Stream.empty();

  @override
  Future<bool> isValidToken(String token) async => false;

  @override
  Future<void> submit(Testimonial testimonial, {required String token}) =>
      throw UnsupportedError('Read-only test repository');
}

/// Viewport sizes from the QA plan (width → height). 600 px is the tablet
/// breakpoint where the Spanish "Proyecto confidencial" label used to
/// overflow at 1.3× text; client cards now stack, and the label is checked
/// at every width.
final _viewports = <double, double>{
  320: 568,
  390: 844,
  600: 900,
  768: 1024,
  1440: 900,
};

const _locales = [Locale('es'), Locale('en')];

Future<void> _settle(WidgetTester tester) async {
  // The tech ticker animates forever, so settle with fixed pumps.
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void _setView(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Widget _app({
  required Locale locale,
  required Widget home,
  required PortfolioLogic logic,
  double textScale = 1,
}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<PortfolioLogic>.value(value: logic),
      ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ChangeNotifierProvider(create: (_) => LanguageProvider()),
    ],
    child: MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(textScale),
        ),
        child: child!,
      ),
      home: home,
    ),
  );
}

Future<_RecordingLogic> _pumpHome(
  WidgetTester tester, {
  required Locale locale,
  required Size size,
}) async {
  _setView(tester, size);
  final logic = _RecordingLogic();
  addTearDown(logic.dispose);
  await tester.pumpWidget(
    _app(
      locale: locale,
      logic: logic,
      home: const HomePage(testimonialRepository: _EmptyTestimonials()),
    ),
  );
  await _settle(tester);
  return logic;
}

AppLocalizations _strings(WidgetTester tester, Type anchor) =>
    AppLocalizations.of(tester.element(find.byType(anchor).first));

Finder _primaryAction(AppLocalizations t) =>
    find.widgetWithText(ElevatedButton, t.homeCtaContact);

Finder _whatsAppAction(AppLocalizations t) =>
    find.widgetWithText(OutlinedButton, t.contactBtnWhatsapp);

void main() {
  // Every section this redesign adds or changes, laid out with the page's
  // 20 px gutter. flutter_test draws each glyph 1em wide, which is wider than
  // the real font, so passing here is a strict check.
  for (final locale in _locales) {
    for (final MapEntry(key: width, value: height) in _viewports.entries) {
      for (final scale in const [1.0, 1.3]) {
        testWidgets(
            'Redesigned sections fit at ${width.toInt()} px, ${scale}x text, '
            '${locale.languageCode}', (tester) async {
          _setView(tester, Size(width, height));
          final logic = _RecordingLogic();
          addTearDown(logic.dispose);
          // Expanded, so every catalog card is measured.
          final catalog = CatalogController()..toggle();
          addTearDown(catalog.dispose);

          await tester.pumpWidget(
            _app(
              locale: locale,
              logic: logic,
              textScale: scale,
              home: Scaffold(
                body: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      HeroSection(onContact: () {}),
                      FeaturedCasesSection(catalog: catalog),
                      const ServicesPage(),
                      CatalogSection(controller: catalog),
                      const LabsSection(),
                      const AboutPage(),
                    ],
                  ),
                ),
              ),
            ),
          );
          await _settle(tester);
          expect(tester.takeException(), isNull);

          final t = _strings(tester, HeroSection);
          expect(find.text('Jorge Grullón'), findsOneWidget);
          expect(find.text(t.heroRole), findsOneWidget);
          expect(find.text(t.heroHeadline), findsOneWidget);
          expect(find.text(t.heroSupport), findsOneWidget);
          for (final action in [_primaryAction(t), _whatsAppAction(t)]) {
            final rect = tester.getRect(action);
            expect(rect.left, greaterThanOrEqualTo(20));
            expect(rect.right, lessThanOrEqualTo(width - 20));
          }
          expect(
            tester.getTopLeft(_primaryAction(t)).dy,
            lessThanOrEqualTo(tester.getTopLeft(_whatsAppAction(t)).dy),
          );

          expect(find.byType(CatalogCard), findsNWidgets(6));

          // About me: three roles and the two stack lines, inside the gutter.
          final roles = AboutPage.rolesFor(t);
          expect(roles, hasLength(3));
          for (final role in roles) {
            for (final text in [role.title, role.summary]) {
              final rect = tester.getRect(find.text(text));
              expect(rect.left, greaterThanOrEqualTo(20), reason: text);
              expect(rect.right, lessThanOrEqualTo(width - 20), reason: text);
            }
          }
          expect(find.textContaining(t.aboutStackMobile), findsOneWidget);
          expect(find.textContaining(t.aboutStackBackend), findsOneWidget);

          // No decorative emoji in any visible text.
          final emoji = RegExp(
            '[\u{1F300}-\u{1FAFF}\u{2600}-\u{27BF}]',
            unicode: true,
          );
          for (final text in tester.widgetList<Text>(find.byType(Text))) {
            final value = text.data ?? text.textSpan?.toPlainText() ?? '';
            expect(emoji.hasMatch(value), isFalse, reason: value);
          }

          // Unsupported metrics stay removed.
          for (final claim in ['90+', '99.9%', '+50', '24/7', '100%']) {
            expect(find.text(claim), findsNothing, reason: claim);
          }
        });
      }
    }
  }

  for (final locale in _locales) {
    for (final size in const [Size(390, 844), Size(1440, 900)]) {
      testWidgets(
          'Home keeps the approved section order at ${size.width.toInt()} px '
          '(${locale.languageCode})', (tester) async {
        await _pumpHome(tester, locale: locale, size: size);
        final t = _strings(tester, HomePage);

        final tops = [
          t.heroHeadline,
          t.casesTitle,
          t.servicesTitle,
          t.contactFormIntro,
          t.catalogTitle,
          t.labsSectionTitle,
          t.testimonialsTitle,
          t.aboutTitle,
        ].map((text) => tester.getTopLeft(find.text(text).first).dy).toList();
        for (var i = 1; i < tops.length; i++) {
          expect(tops[i], greaterThan(tops[i - 1]), reason: 'section $i');
        }
      });
    }
  }

  for (final locale in _locales) {
    testWidgets(
        'Hero actions open the contact form and WhatsApp '
        '(${locale.languageCode})', (tester) async {
      final logic = await _pumpHome(
        tester,
        locale: locale,
        size: const Size(390, 844),
      );
      final t = _strings(tester, HomePage);

      await tester.ensureVisible(_whatsAppAction(t));
      await tester.pump();
      await tester.tap(_whatsAppAction(t));
      await tester.pump();
      expect(logic.whatsApp, [t.contactWhatsAppPrefill]);

      await tester.ensureVisible(_primaryAction(t));
      await tester.pump();
      await tester.tap(_primaryAction(t));
      await _settle(tester);
      final nameField = find.byType(TextFormField).first;
      final editable = find.descendant(
        of: nameField,
        matching: find.byType(EditableText),
      );
      expect(tester.widget<EditableText>(editable).focusNode.hasFocus, isTrue);
      final top = tester.getTopLeft(nameField).dy;
      expect(top, greaterThanOrEqualTo(0));
      expect(top, lessThan(844));
    });
  }

  testWidgets('Keyboard reaches the primary action, then WhatsApp',
      (tester) async {
    final logic = await _pumpHome(
      tester,
      locale: const Locale('en'),
      size: const Size(1440, 900),
    );
    final t = _strings(tester, HomePage);

    bool focusIsIn(Finder finder) {
      final focused = FocusManager.instance.primaryFocus?.context;
      if (focused == null) return false;
      return find
          .descendant(of: finder, matching: find.byWidget(focused.widget))
          .evaluate()
          .isNotEmpty;
    }

    var presses = 0;
    while (!focusIsIn(_primaryAction(t)) && presses < 10) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      presses++;
    }
    expect(focusIsIn(_primaryAction(t)), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(focusIsIn(_whatsAppAction(t)), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(logic.whatsApp, [t.contactWhatsAppPrefill]);
  });

  testWidgets('Featured cases show only the two public apps', (tester) async {
    await _pumpHome(
      tester,
      locale: const Locale('en'),
      size: const Size(1440, 900),
    );
    final t = _strings(tester, HomePage);
    final cases = find.byType(FeaturedCasesSection);

    expect(find.byType(FeaturedCaseCard), findsNWidgets(2));
    for (final text in [
      t.catalogNameFinanzas,
      t.catalogNamePomodoro,
      t.caseFinanceProblem,
      t.caseFinanceContribution,
      t.caseFinanceResult,
      t.casePomodoroProblem,
      t.casePomodoroContribution,
      t.casePomodoroResult,
    ]) {
      expect(
        find.descendant(of: cases, matching: find.text(text)),
        findsOneWidget,
        reason: text,
      );
    }
    for (final corporate in ['Tropigas', 'Bixolon', 'VIPSUP', 'Prosystem']) {
      expect(
        find.descendant(of: cases, matching: find.textContaining(corporate)),
        findsNothing,
        reason: corporate,
      );
    }
  });

  for (final locale in _locales) {
    testWidgets(
        'Client-facing sections avoid developer jargon '
        '(${locale.languageCode})', (tester) async {
      await _pumpHome(tester, locale: locale, size: const Size(1440, 900));
      final t = _strings(tester, HomePage);
      final jargon = RegExp(
        r'\b(APIs?|REST|GraphQL|backend|SDK|UI/UX|SEO|responsive|'
        r'refactor\w*|BLoC|Clean Architecture|ESC/POS|NestJS|Node\.js)\b',
        caseSensitive: false,
      );

      // Tool names may appear only as chips, under the "Tools I use" label.
      final cases = FeaturedCasesSection.casesFor(t);
      final toolNames = {
        for (final item in cases) ...item.technologies,
        for (final chip in tester.widgetList<TechChip>(find.byType(TechChip)))
          chip.label,
      };
      // The engineering decision is written for technical readers.
      final technical = {
        ...toolNames,
        for (final item in cases) item.decision?.text,
      };

      for (final section in [
        HeroSection,
        FeaturedCasesSection,
        ServicesPage,
        LabsSection
      ]) {
        final texts = tester.widgetList<Text>(
          find.descendant(
              of: find.byType(section), matching: find.byType(Text)),
        );
        expect(texts, isNotEmpty, reason: '$section');
        for (final text in texts) {
          final value = text.data ?? text.textSpan?.toPlainText() ?? '';
          if (technical.contains(value)) continue;
          expect(jargon.hasMatch(value), isFalse, reason: '$section: $value');
        }
      }
      expect(jargon.hasMatch(t.aboutBio), isFalse, reason: t.aboutBio);
      // Three service cards and two cases.
      expect(find.text(t.toolsUsedLabel), findsNWidgets(5));
    });
  }

  for (final locale in _locales) {
    testWidgets(
        'Screenshot falls back to a localized message '
        '(${locale.languageCode})', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              final t = AppLocalizations.of(context);
              return Center(
                child: SizedBox(
                  width: 210,
                  child: DefaultAssetBundle(
                    bundle: _MissingAssetBundle(),
                    child: AppScreenshot(
                      imagePath: 'assets/images/does-not-exist.webp',
                      semanticLabel: t.heroScreenshotLabel,
                      fallbackMessage: t.heroScreenshotFallback,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      final t = _strings(tester, AppScreenshot);

      expect(find.text(t.heroScreenshotFallback), findsOneWidget);
      expect(find.bySemanticsLabel(t.heroScreenshotFallback), findsOneWidget);
      expect(find.bySemanticsLabel(t.heroScreenshotLabel), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }
}

/// Fails every asset load at once. In the Chrome test runner a request for
/// a missing asset never completes, so the test injects the failure instead.
class _MissingAssetBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) =>
      Future.error(FlutterError('Unable to load asset: "$key".'));
}
