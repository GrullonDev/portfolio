import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portafolio_app/bloc/logic.dart';
import 'package:portafolio_app/features/about_me/widgets/certifications_section.dart';
import 'package:portafolio_app/features/about_me/widgets/experience_timeline.dart';
import 'package:portafolio_app/features/contact/contact_page.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class _DraftRecorder extends PortfolioLogic {
  final drafts = <({String subject, String body})>[];

  @override
  Future<bool> openEmailDraft(
      {required String subject, required String body}) async {
    drafts.add((subject: subject, body: body));
    return true;
  }
}

void main() {
  for (final locale in const [Locale('es'), Locale('en')]) {
    for (final width in [320.0, 390.0, 600.0, 1024.0]) {
      testWidgets('About sections fit at $width in ${locale.languageCode}',
          (tester) async {
        tester.view.physicalSize = Size(width, 568);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          MaterialApp(
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Builder(
                builder: (context) => MediaQuery(
                  data: MediaQuery.of(context).copyWith(
                    textScaler: const TextScaler.linear(1.3),
                  ),
                  child: const SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      children: [ExperienceTimeline(), CertificationsSection()],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        final timeline = find.byType(ExperienceTimeline);
        final strings = AppLocalizations.of(tester.element(timeline));
        final title = tester.getRect(find.text(strings.expTropigasRole).first);
        final badge = tester.getRect(find.text(strings.expTropigasBadge).first);
        final certification = tester.getRect(find.text('Certificaciones'));
        for (final bounds in [title, badge, certification]) {
          expect(bounds.left, greaterThanOrEqualTo(40));
          expect(bounds.right, lessThanOrEqualTo(width - 40));
        }
        if (width <= 390) {
          expect(badge.top, greaterThanOrEqualTo(title.bottom));
        }
      });
    }
  }

  testWidgets('Contact validates fields and prepares a localized email draft',
      (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final nameFocus = FocusNode();
    final logic = _DraftRecorder();
    addTearDown(nameFocus.dispose);
    addTearDown(logic.dispose);

    await tester.pumpWidget(
      ChangeNotifierProvider<PortfolioLogic>.value(
        value: logic,
        child: MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: const TextScaler.linear(1.3),
                ),
                child: SingleChildScrollView(
                  child: ContactPage(nameFocus: nameFocus),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final submit =
        find.widgetWithText(ElevatedButton, 'Abrir borrador de correo');
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(logic.drafts, isEmpty);
    expect(find.text('Por favor, ingresa tu nombre'), findsOneWidget);
    expect(find.text('Ingresa un correo electrónico válido'), findsOneWidget);
    expect(find.text('Por favor, ingresa un mensaje'), findsOneWidget);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), '  Lucía Pérez  ');
    await tester.enterText(fields.at(1), 'invalid@');
    await tester.enterText(
        fields.at(2), 'Primera línea & más?\nSegunda línea + #');
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(logic.drafts, isEmpty);
    expect(find.text('Ingresa un correo electrónico válido'), findsOneWidget);

    await tester.enterText(fields.at(1), 'lucia+qa@example.com');
    await tester.ensureVisible(submit);
    await tester.tap(submit);
    await tester.pumpAndSettle();

    expect(logic.drafts.single, (
      subject: 'Consulta de proyecto desde el portafolio',
      body: 'Nombre: Lucía Pérez\r\n'
          'Correo electrónico: lucia+qa@example.com\r\n'
          'Mensaje: Primera línea & más?\r\nSegunda línea + #',
    ));
    expect(
      find.widgetWithText(SelectableText, PortfolioLogic.contactEmail),
      findsOneWidget,
    );
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        throw PlatformException(code: 'copy_fail');
      }
      return null;
    });
    addTearDown(() =>
        messenger.setMockMethodCallHandler(SystemChannels.platform, null));
    final copy = find.byTooltip('Copiar dirección de correo');
    await tester.ensureVisible(copy);
    await tester.tap(copy);
    await tester.pumpAndSettle();
    expect(
      find.text('Selecciona la dirección de correo para copiarla manualmente.'),
      findsOneWidget,
    );
    expect(find.text('Mensaje enviado correctamente.'), findsNothing);
  });
}
