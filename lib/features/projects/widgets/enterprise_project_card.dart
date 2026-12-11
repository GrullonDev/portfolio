import 'package:flutter/material.dart';
import 'package:portafolio_app/features/projects/widgets/beta_request_sheet.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';

class EnterpriseProjectCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String contribution;
  final String? result;
  final String? objective;
  final String? challenges;
  final String? solution;
  final String? learning;
  final List<String> technologies;
  final Widget? trailingIcon;
  final List<Widget>? actions;
  final List<BetaPlatform>? betaPlatforms;

  const EnterpriseProjectCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.contribution,
    this.result,
    required this.technologies,
    this.objective,
    this.challenges,
    this.solution,
    this.learning,
    this.trailingIcon,
    this.actions,
    this.betaPlatforms,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 16, color: Color(0xFFA0A0A0)),
        ),
      ],
    );
    final icon = trailingIcon == null
        ? null
        : Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: const Color(0xFF7B61FF).withValues(alpha: 0.3),
              ),
            ),
            child: trailingIcon,
          );

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF151921),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white10,
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon == null)
            heading
          else
            LayoutBuilder(
              builder: (context, constraints) {
                final scale = MediaQuery.textScalerOf(context).scale(24) / 24;
                if (constraints.maxWidth < 220 * scale) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [icon, const SizedBox(height: 12), heading],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: heading),
                    const SizedBox(width: 16),
                    icon,
                  ],
                );
              },
            ),
          const SizedBox(height: 32),
          if (objective != null)
            _StoryItem(label: t.projectObjective, content: objective!),
          if (challenges != null)
            _StoryItem(label: t.projectChallenges, content: challenges!),
          if (solution != null)
            _StoryItem(label: t.projectSolution, content: solution!),
          if (learning != null)
            _StoryItem(label: t.projectLearning, content: learning!),
          const Divider(color: Colors.white10, height: 48),
          Text(
            t.projectContributionLabel,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFFB9A7FF),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            contribution,
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Color(0xFFD1D5DB),
            ),
          ),
          if (result?.isNotEmpty ?? false) ...[
            const SizedBox(height: 16),
            Text(
              t.projectResultLabel,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFFB9A7FF),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              result!,
              style: const TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Color(0xFFD1D5DB),
              ),
            ),
          ],
          const SizedBox(height: 32),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: technologies
                .map(
                  (tech) => Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF9D5CFF).withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: const Color(0xFF9D5CFF).withValues(alpha: 0.2),
                      ),
                    ),
                    child: Text(
                      tech,
                      style: const TextStyle(
                        color: Color(0xFF9D5CFF),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          if ((actions?.isNotEmpty ?? false) || betaPlatforms != null) ...[
            const SizedBox(height: 32),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                ...?actions,
                if (betaPlatforms != null)
                  FilledButton.icon(
                    onPressed: () => showBetaRequestSheet(
                      context,
                      projectName: title,
                      platforms: betaPlatforms!,
                    ),
                    icon: const Icon(Icons.rocket_launch, size: 18),
                    label: Text(t.btnJoinBeta),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF7B61FF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _StoryItem extends StatelessWidget {
  final String label;
  final String content;

  const _StoryItem({required this.label, required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 12,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w800,
              color: Color(0xFF7B61FF),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            content,
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Color(0xFFD1D5DB),
            ),
          ),
        ],
      ),
    );
  }
}

/// Marks client work whose code and details cannot be shared.
class ConfidentialBadge extends StatelessWidget {
  const ConfidentialBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF102A20),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF1F4D36)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.lock_outline, size: 18, color: Color(0xFF4ADE80)),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              AppLocalizations.of(context).clientConfidential,
              style: const TextStyle(
                color: Color(0xFF4ADE80),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
