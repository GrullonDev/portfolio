import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portafolio_app/bloc/logic.dart';
import 'package:portafolio_app/features/cases/featured_cases_section.dart';
import 'package:portafolio_app/features/catalog/presentation/catalog_section.dart';
import 'package:portafolio_app/features/home_page.dart';
import 'package:portafolio_app/features/recruiters/ai_engineering_block.dart';
import 'package:portafolio_app/features/recruiters/engineering_decision_block.dart';
import 'package:portafolio_app/features/recruiters/recruiters_section.dart';
import 'package:portafolio_app/features/testimonials/domain/testimonial.dart';
import 'package:portafolio_app/features/testimonials/domain/testimonial_repository.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:portafolio_app/utils/const/images_assets.dart';
import 'package:portafolio_app/utils/language/language_provider.dart';
import 'package:portafolio_app/utils/theme_switcher/theme_switcher_bloc.dart';
import 'package:portafolio_app/utils/widgets/app_screenshot.dart';
import 'package:provider/provider.dart';

/// Records every handoff instead of opening a browser, a download or an app.
class _RecordingLogic extends PortfolioLogic {
  final urls = <String>[];
  final whatsApp = <String>[];
  int cvDownloads = 0;

  @override
  Future<void> launchURL(String url) async => urls.add(url);

  @override
  Future<bool> launchWhatsApp(String message) async {
    whatsApp.add(message);
    return true;
  }

  @override
  Future<void> downloadCV() async => cvDownloads++;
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

/// Testimonials that arrive whenever the test decides, like Firestore
/// answering after the first frames.
class _LateTestimonials implements TestimonialRepository {
  final controller = StreamController<List<Testimonial>>();

  @override
  Stream<List<Testimonial>> watchApproved() => controller.stream;

  @override
  Future<bool> isValidToken(String token) async => false;

  @override
  Future<void> submit(Testimonial testimonial, {required String token}) =>
      throw UnsupportedError('Read-only test repository');
}

Testimonial _longTestimonial(String name) => Testimonial(
      name: name,
      jobTitle: 'QA',
      rating: 5,
      comment: List.filled(120, 'Texto de prueba largo.').join(' '),
    );

const _locales = [Locale('es'), Locale('en')];

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<_RecordingLogic> _pumpHome(
  WidgetTester tester, {
  required Locale locale,
  required Size size,
  HomeSection initialSection = HomeSection.top,
  double textScale = 1,
  TestimonialRepository repository = const _EmptyTestimonials(),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final logic = _RecordingLogic();
  addTearDown(logic.dispose);

  await tester.pumpWidget(
    MultiProvider(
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
        home: HomePage(
          testimonialRepository: repository,
          initialSection: initialSection,
        ),
      ),
    ),
  );
  await _settle(tester);
  return logic;
}

AppLocalizations _strings(WidgetTester tester) =>
    AppLocalizations.of(tester.element(find.byType(HomePage)));

Finder _inRecruiters(Finder finder) =>
    find.descendant(of: find.byType(RecruitersSection), matching: finder);

Finder _cvAction(AppLocalizations t) =>
    _inRecruiters(find.widgetWithText(FilledButton, t.btnDownloadCV));

Finder _gitHubAction(AppLocalizations t) =>
    _inRecruiters(find.widgetWithText(OutlinedButton, t.recruitersGitHub));

Finder _contactAction(AppLocalizations t) =>
    _inRecruiters(find.widgetWithText(OutlinedButton, t.recruitersContact));

Finder _aiEvidence(AppLocalizations t) => find.descendant(
      of: find.byType(AiEngineeringBlock),
      matching: find.widgetWithText(OutlinedButton, t.aiEvidence),
    );

/// The recruiter heading holds focus (see HomePage._recruitersFocus).
bool _headingFocused() =>
    FocusManager.instance.primaryFocus?.debugLabel == 'recruiters heading';

bool _focusIsIn(Finder finder) {
  final focused = FocusManager.instance.primaryFocus?.context;
  if (focused == null) return false;
  return find
      .descendant(of: finder, matching: find.byWidget(focused.widget))
      .evaluate()
      .isNotEmpty;
}

void _expectOnScreen(WidgetTester tester, Finder finder, double height) {
  final rect = tester.getRect(finder);
  expect(rect.top, greaterThanOrEqualTo(0));
  expect(rect.bottom, lessThanOrEqualTo(height));
}

void main() {
  for (final locale in _locales) {
    for (final size in const [
      Size(320, 568),
      Size(390, 844),
      Size(1440, 900)
    ]) {
      for (final scale in const [1.0, 1.3]) {
        testWidgets(
            'Recruiter section shows confirmed facts and fits at '
            '${size.width.toInt()} px, ${scale}x (${locale.languageCode})',
            (tester) async {
          await _pumpHome(
            tester,
            locale: locale,
            size: size,
            textScale: scale,
          );
          expect(tester.takeException(), isNull);
          final t = _strings(tester);

          for (final text in [
            t.recruitersTitle,
            t.heroRole,
            t.recruitersSupport,
            t.recruitersFactLocation,
            t.recruitersFactRemote,
            t.recruitersFactLanguages,
            t.homeAvailableStatus,
          ]) {
            final finder = _inRecruiters(find.text(text));
            expect(finder, findsOneWidget, reason: text);
            final rect = tester.getRect(finder);
            expect(rect.left, greaterThanOrEqualTo(20), reason: text);
            expect(
              rect.right,
              lessThanOrEqualTo(size.width - 20),
              reason: text,
            );
          }
          for (final action in [
            _cvAction(t),
            _gitHubAction(t),
            _contactAction(t),
          ]) {
            expect(action, findsOneWidget);
            expect(
              tester.getRect(action).right,
              lessThanOrEqualTo(size.width - 20),
            );
          }

          // Placed after About me and just above the footer with the CV.
          final about = tester.getTopLeft(find.text(t.aboutTitle)).dy;
          final section = tester.getTopLeft(find.byType(RecruitersSection)).dy;
          expect(section, greaterThan(about));
        });
      }
    }
  }

  for (final locale in _locales) {
    testWidgets(
        'Recruiter actions hand off to the CV, GitHub and the contact form '
        '(${locale.languageCode})', (tester) async {
      final logic = await _pumpHome(
        tester,
        locale: locale,
        size: const Size(390, 844),
      );
      final t = _strings(tester);

      await tester.ensureVisible(_cvAction(t));
      await tester.pump();
      await tester.tap(_cvAction(t));
      await tester.pump();
      expect(logic.cvDownloads, 1);

      await tester.tap(_gitHubAction(t));
      await tester.pump();
      expect(logic.urls, [kGitHubProfileUrl]);

      await tester.tap(_contactAction(t));
      await _settle(tester);
      final nameField = find.byType(TextFormField).first;
      final editable = find.descendant(
        of: nameField,
        matching: find.byType(EditableText),
      );
      expect(tester.widget<EditableText>(editable).focusNode.hasFocus, isTrue);
      _expectOnScreen(tester, nameField, 844);
      // Nothing is sent: no WhatsApp handoff, no extra URL.
      expect(logic.whatsApp, isEmpty);
      expect(logic.urls, [kGitHubProfileUrl]);
    });
  }

  for (final size in const [Size(390, 844), Size(1440, 900)]) {
    testWidgets(
        'The recruiters link opens the section and keyboard continues there '
        '(${size.width.toInt()} px)', (tester) async {
      await _pumpHome(
        tester,
        locale: const Locale('en'),
        size: size,
        initialSection: HomeSection.recruiters,
      );
      final t = _strings(tester);

      _expectOnScreen(
        tester,
        _inRecruiters(find.text(t.recruitersTitle)),
        size.height,
      );
      // The heading holds focus; Tab continues to the CV action.
      expect(_headingFocused(), isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(_focusIsIn(_cvAction(t)), isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(_focusIsIn(_gitHubAction(t)), isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(_focusIsIn(_contactAction(t)), isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(_focusIsIn(_aiEvidence(t)), isTrue);
    });
  }

  for (final locale in _locales) {
    for (final size in const [Size(320, 568), Size(1440, 900)]) {
      testWidgets(
          'The header link scrolls to the recruiter section at '
          '${size.width.toInt()} px (${locale.languageCode})', (tester) async {
        await _pumpHome(tester, locale: locale, size: size);
        final t = _strings(tester);
        final appBar = find.byType(AppBar).evaluate().isEmpty
            ? find.byType(Scaffold)
            : find.byType(AppBar);
        expect(appBar, findsWidgets);

        final link = size.width < 600
            ? find.byTooltip(t.recruitersTitle)
            : find.widgetWithText(TextButton, t.recruitersTitle);
        expect(link, findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.tap(link);
        await _settle(tester);
        _expectOnScreen(
          tester,
          _inRecruiters(find.text(t.recruitersTitle)),
          size.height,
        );
        expect(_headingFocused(), isTrue);
      });
    }
  }

  for (final locale in _locales) {
    testWidgets(
        'Finanzas Maestras case shows three demo screenshots '
        '(${locale.languageCode})', (tester) async {
      final logic = await _pumpHome(
        tester,
        locale: locale,
        size: const Size(1440, 900),
      );
      final t = _strings(tester);
      final finance = find.byType(FeaturedCaseCard).first;

      final shots = find.descendant(
        of: finance,
        matching: find.byType(AppScreenshot),
      );
      expect(shots, findsNWidgets(3));
      expect(
        tester.widgetList<AppScreenshot>(shots).map((s) => s.imagePath),
        [
          ImageAssets.financeDemo1,
          ImageAssets.financeDemo2,
          ImageAssets.financeDemo3,
        ],
      );
      expect(
        tester.widgetList<AppScreenshot>(shots).map((s) => s.semanticLabel),
        [
          t.caseFinanceShot1Desc,
          t.caseFinanceShot2Desc,
          t.caseFinanceShot3Desc
        ],
      );
      // Illustrative renders, labelled as such; never "app screenshots".
      expect(
        find.descendant(
          of: finance,
          matching: find.text(t.caseFinanceGalleryLabel),
        ),
        findsOneWidget,
      );
      for (final caption in [
        t.caseFinanceShot1,
        t.caseFinanceShot2,
        t.caseFinanceShot3,
      ]) {
        expect(
          find.descendant(of: finance, matching: find.text(caption)),
          findsOneWidget,
          reason: caption,
        );
      }

      // Pomodoro keeps its single screenshot.
      final pomodoro = find.byType(FeaturedCaseCard).last;
      expect(
        find.descendant(of: pomodoro, matching: find.byType(AppScreenshot)),
        findsOneWidget,
      );
      expect(logic.urls, isEmpty);
    });
  }

  for (final locale in _locales) {
    for (final size in const [Size(320, 568), Size(1440, 900)]) {
      testWidgets(
          'The engineering decision appears only for recruiters at '
          '${size.width.toInt()} px (${locale.languageCode})', (tester) async {
        final logic = await _pumpHome(
          tester,
          locale: locale,
          size: size,
          textScale: 1.3,
        );
        expect(tester.takeException(), isNull);
        final t = _strings(tester);

        for (final text in [
          '${t.caseLabelDecision} · ${t.catalogNameFinanzas}',
          t.caseFinanceDecision,
        ]) {
          // Once on the whole page, and inside the recruiter section.
          expect(find.text(text), findsOneWidget, reason: text);
          expect(_inRecruiters(find.text(text)), findsOneWidget, reason: text);
        }

        final evidence = _inRecruiters(
          find.widgetWithText(OutlinedButton, t.caseDecisionEvidence),
        );
        await tester.ensureVisible(evidence);
        await tester.pump();
        await tester.tap(evidence);
        await tester.pump();
        expect(logic.urls, [kFinanceDecisionEvidenceUrl]);

        final repoUrl = FeaturedCasesSection.casesFor(t).first.repoUrl;
        expect(
          kFinanceDecisionEvidenceUrl,
          startsWith('$repoUrl/blob/main/test/'),
        );
      });
    }
  }

  testWidgets('Opening the page normally does not jump to recruiters',
      (tester) async {
    await _pumpHome(
      tester,
      locale: const Locale('es'),
      size: const Size(390, 844),
    );
    final t = _strings(tester);
    _expectOnScreen(tester, find.text(t.heroHeadline), 844);
    expect(find.byType(CatalogSection), findsOneWidget);
  });

  for (final locale in _locales) {
    for (final size in const [
      Size(320, 568),
      Size(390, 844),
      Size(1440, 900)
    ]) {
      for (final scale in const [1.0, 1.3]) {
        testWidgets(
            'AI-assisted engineering block reads in order at '
            '${size.width.toInt()} px, ${scale}x (${locale.languageCode})',
            (tester) async {
          await _pumpHome(
            tester,
            locale: locale,
            size: size,
            textScale: scale,
          );
          expect(tester.takeException(), isNull);
          final t = _strings(tester);
          final block = find.byType(AiEngineeringBlock);
          expect(
            find.descendant(
                of: find.byType(RecruitersSection), matching: block),
            findsOneWidget,
          );

          final texts = [
            t.aiTitle,
            t.aiIntro,
            ...AiEngineeringBlock.stepsFor(t),
            t.aiExample,
          ];
          for (final text in texts) {
            final finder =
                find.descendant(of: block, matching: find.text(text));
            expect(finder, findsOneWidget, reason: text);
            final rect = tester.getRect(finder);
            expect(rect.left, greaterThanOrEqualTo(20), reason: text);
            expect(rect.right, lessThanOrEqualTo(size.width - 20),
                reason: text);
          }

          // The four steps read in order: top to bottom on narrow screens,
          // left to right on wide ones.
          final steps = AiEngineeringBlock.stepsFor(t)
              .map((s) => tester.getTopLeft(find.text(s)))
              .toList();
          for (var i = 1; i < steps.length; i++) {
            final narrow = size.width < 700;
            expect(
              narrow ? steps[i].dy : steps[i].dx,
              greaterThan(narrow ? steps[i - 1].dy : steps[i - 1].dx),
            );
          }
          expect(_aiEvidence(t), findsOneWidget);
        });
      }
    }
  }

  for (final locale in _locales) {
    testWidgets('AI block copy matches the evidence (${locale.languageCode})',
        (tester) async {
      final semantics = tester.ensureSemantics();
      final logic = await _pumpHome(
        tester,
        locale: locale,
        size: const Size(390, 844),
      );
      final t = _strings(tester);

      // Exactly the reported counts, and no device or deployment claims.
      expect(RegExp(r'\b53\b').allMatches(t.aiExample), hasLength(2));
      expect(t.aiExample, contains('Chrome'));
      for (final text in [
        t.aiIntro,
        t.aiExample,
        ...AiEngineeringBlock.stepsFor(t)
      ]) {
        expect(
          RegExp(r'iPhone|Android|TestFlight|deploy|desplieg|producci|production|%',
                  caseSensitive: false)
              .hasMatch(text),
          isFalse,
          reason: text,
        );
      }

      // Each step is announced with its position.
      final steps = AiEngineeringBlock.stepsFor(t);
      for (var i = 0; i < steps.length; i++) {
        expect(
          find.bySemanticsLabel(t.aiStepSemantics(i + 1, 4, steps[i])),
          findsOneWidget,
        );
      }

      await tester.ensureVisible(_aiEvidence(t));
      await tester.pump();
      await tester.tap(_aiEvidence(t));
      await tester.pump();
      expect(logic.urls, [kAiCaseEvidenceUrl]);
      semantics.dispose();
    });
  }

  for (final locale in _locales) {
    for (final size in const [Size(320, 568), Size(390, 844)]) {
      for (final scale in const [1.0, 1.3]) {
        testWidgets(
            'Finanzas gallery stays readable at ${size.width.toInt()} px, '
            '${scale}x (${locale.languageCode})', (tester) async {
          await _pumpHome(
            tester,
            locale: locale,
            size: size,
            textScale: scale,
          );
          expect(tester.takeException(), isNull);
          final t = _strings(tester);
          final finance = find.byType(FeaturedCaseCard).first;

          for (final text in [
            t.caseFinanceGalleryLabel,
            t.caseFinanceShot1,
            t.caseFinanceShot2,
            t.caseFinanceShot3,
          ]) {
            final rect = tester.getRect(
              find.descendant(of: finance, matching: find.text(text)),
            );
            expect(rect.left, greaterThanOrEqualTo(20), reason: text);
            expect(rect.right, lessThanOrEqualTo(size.width - 20),
                reason: text);
          }
          // One per row on phones, each as wide as the card allows, so the
          // text inside the image stays legible; stacked in flow order.
          final shots = find.descendant(
            of: finance,
            matching: find.byType(AppScreenshot),
          );
          final rects = [
            for (final element in shots.evaluate())
              tester.getRect(find.byWidget(element.widget)),
          ];
          expect(rects, hasLength(3));
          for (var i = 0; i < rects.length; i++) {
            expect(rects[i].width, greaterThanOrEqualTo(230));
            expect(rects[i].right, lessThanOrEqualTo(size.width - 20));
            if (i > 0) {
              expect(rects[i].top, greaterThan(rects[i - 1].bottom));
            }
          }
        });
      }
    }
  }

  for (final locale in _locales) {
    for (final size in const [Size(320, 568), Size(390, 844)]) {
      testWidgets(
          'A direct recruiters link stays on the heading while the page grows '
          '(${size.width.toInt()} px, ${locale.languageCode})', (tester) async {
        final late = _LateTestimonials();
        addTearDown(late.controller.close);
        await _pumpHome(
          tester,
          locale: locale,
          size: size,
          textScale: 1.3,
          initialSection: HomeSection.recruiters,
          repository: late,
        );
        final t = _strings(tester);
        final heading = _inRecruiters(find.text(t.recruitersTitle));

        void expectHeadingBelowHeader() {
          final rect = tester.getRect(heading);
          // The fixed header is kToolbarHeight + 1 px border.
          expect(rect.top, greaterThanOrEqualTo(kToolbarHeight + 1));
          expect(rect.bottom, lessThanOrEqualTo(size.height));
        }

        expectHeadingBelowHeader();

        // Content above the section grows after the first jump, as images,
        // fonts and Firestore data do in the browser.
        late.controller.add([_longTestimonial('A')]);
        await _settle(tester);
        expectHeadingBelowHeader();

        // Focus is on the heading, which is on screen (checked above).
        expect(_headingFocused(), isTrue);
      });
    }
  }

  testWidgets('Scrolling by hand releases the recruiter anchor',
      (tester) async {
    final late = _LateTestimonials();
    addTearDown(late.controller.close);
    await _pumpHome(
      tester,
      locale: const Locale('en'),
      size: const Size(390, 844),
      initialSection: HomeSection.recruiters,
      repository: late,
    );
    final t = _strings(tester);
    final heading = _inRecruiters(find.text(t.recruitersTitle));

    await tester.drag(
      find.byType(SingleChildScrollView).first,
      const Offset(0, 300),
    );
    await _settle(tester);
    final afterDrag = tester.getRect(heading).top;

    late.controller.add([_longTestimonial('B')]);
    await _settle(tester);
    // Not pulled back: the content that grew above pushes the heading down.
    expect(tester.getRect(heading).top, greaterThan(afterDrag));
  });
}
