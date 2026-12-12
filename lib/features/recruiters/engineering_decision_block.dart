import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import 'package:portafolio_app/bloc/logic.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:portafolio_app/utils/widgets/focus_ring.dart';

/// Public tests in the Finanzas Maestras repository that back the decision.
const kFinanceDecisionEvidenceUrl =
    'https://github.com/GrullonDev/PersonalFinance/blob/'
    'main/test/features/quick_finance/data/mappers/'
    'legacy_transaction_mapper_test.dart';

/// One engineering decision from Finanzas Maestras with a link to its tests.
/// It is written for technical readers, so it lives with the recruiter
/// content instead of the client-facing case.
class EngineeringDecisionBlock extends StatelessWidget {
  const EngineeringDecisionBlock({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            '${t.caseLabelDecision} · ${t.catalogNameFinanzas}',
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          t.caseFinanceDecision,
          style: const TextStyle(
            fontSize: 15,
            height: 1.5,
            color: Color(0xFFD1D5DB),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => context
              .read<PortfolioLogic>()
              .launchURL(kFinanceDecisionEvidenceUrl),
          icon: const FaIcon(FontAwesomeIcons.github, size: 16),
          label: Text(t.caseDecisionEvidence),
          style: withFocusRing(
            OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
            idle: const BorderSide(color: Colors.white24),
          ),
        ),
      ],
    );
  }
}
