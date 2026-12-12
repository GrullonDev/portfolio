import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import 'package:portafolio_app/bloc/logic.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:portafolio_app/utils/widgets/focus_ring.dart';

/// Public, merged pull request of the portfolio redesign. Its head commit is
/// the one Codex approved.
const kAiCaseEvidenceUrl = 'https://github.com/GrullonDev/portfolio/pull/26';

/// How this portfolio's redesign was built with AI agents: a short paragraph,
/// the four-step workflow and one concrete example. Every number here comes
/// from the QA run on the approved commit; nothing claims device testing or a
/// deployment.
class AiEngineeringBlock extends StatelessWidget {
  const AiEngineeringBlock({super.key});

  static List<String> stepsFor(AppLocalizations t) => [
        t.aiStepScope,
        t.aiStepImplement,
        t.aiStepReview,
        t.aiStepPublish,
      ];

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final steps = stepsFor(t);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            t.aiTitle,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(t.aiIntro, style: _body),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final tiles = [
              for (var i = 0; i < steps.length; i++)
                _StepTile(
                  number: i + 1,
                  total: steps.length,
                  label: steps[i],
                ),
            ];
            if (constraints.maxWidth < 640) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final tile in tiles)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: tile,
                    ),
                ],
              );
            }
            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < tiles.length; i++) ...[
                    if (i > 0) const SizedBox(width: 8),
                    Expanded(child: tiles[i]),
                  ],
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        Text(t.aiExample, style: _body),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () =>
              context.read<PortfolioLogic>().launchURL(kAiCaseEvidenceUrl),
          icon: const FaIcon(FontAwesomeIcons.github, size: 16),
          label: Text(t.aiEvidence),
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

  static const _body = TextStyle(
    fontSize: 15,
    height: 1.5,
    color: Color(0xFFD1D5DB),
  );
}

class _StepTile extends StatelessWidget {
  const _StepTile({
    required this.number,
    required this.total,
    required this.label,
  });

  final int number;
  final int total;
  final String label;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Semantics(
      container: true,
      label: t.aiStepSemantics(number, total, label),
      child: ExcludeSemantics(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF9D5CFF).withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFF9D5CFF).withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 26,
                height: 26,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: kCtaFill,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$number',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.4,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
