import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:portafolio_app/features/catalog/domain/catalog_entry.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';

/// Localized name, benefit and icon for each catalog product.
extension CatalogEntryText on CatalogId {
  String name(AppLocalizations t) => switch (this) {
        CatalogId.amarillas => t.catalogNameAmarillas,
        CatalogId.finanzasMaestras => t.catalogNameFinanzas,
        CatalogId.eduPlay => t.catalogNameEduPlay,
        CatalogId.pomodoroFocus => t.catalogNamePomodoro,
        CatalogId.fitMotiv => t.catalogNameFitMotiv,
        CatalogId.proSystemSecurity => t.catalogNameProSystem,
      };

  String benefit(AppLocalizations t) => switch (this) {
        CatalogId.amarillas => t.catalogBenefitAmarillas,
        CatalogId.finanzasMaestras => t.catalogBenefitFinanzas,
        CatalogId.eduPlay => t.catalogBenefitEduPlay,
        CatalogId.pomodoroFocus => t.catalogBenefitPomodoro,
        CatalogId.fitMotiv => t.catalogBenefitFitMotiv,
        CatalogId.proSystemSecurity => t.catalogBenefitProSystem,
      };

  IconData get icon => switch (this) {
        CatalogId.amarillas => Icons.local_florist_outlined,
        CatalogId.finanzasMaestras => Icons.account_balance_wallet_outlined,
        CatalogId.eduPlay => Icons.school_outlined,
        CatalogId.pomodoroFocus => Icons.timer_outlined,
        CatalogId.fitMotiv => Icons.fitness_center,
        CatalogId.proSystemSecurity => Icons.shield_outlined,
      };
}

extension CatalogLinkText on CatalogLinkKind {
  String label(AppLocalizations t) => switch (this) {
        CatalogLinkKind.webApp => t.catalogLinkWebApp,
        CatalogLinkKind.testFlight => t.catalogLinkTestFlight,
        CatalogLinkKind.googlePlay => t.catalogLinkGooglePlay,
        CatalogLinkKind.website => t.catalogLinkWebsite,
        CatalogLinkKind.betaRequest => t.catalogLinkBeta,
      };

  Widget get icon => switch (this) {
        CatalogLinkKind.webApp => const Icon(Icons.open_in_browser, size: 18),
        CatalogLinkKind.testFlight =>
          const FaIcon(FontAwesomeIcons.apple, size: 16),
        CatalogLinkKind.googlePlay =>
          const FaIcon(FontAwesomeIcons.googlePlay, size: 16),
        CatalogLinkKind.website => const Icon(Icons.language, size: 18),
        CatalogLinkKind.betaRequest =>
          const Icon(Icons.rocket_launch, size: 18),
      };
}
