import 'package:flutter/material.dart';

import 'package:portafolio_app/features/projects/widgets/beta_request_sheet.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';

class MiniProjectCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<String> technologies;
  final VoidCallback? onCodePressed;
  final List<BetaPlatform>? betaPlatforms;

  const MiniProjectCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.technologies,
    this.onCodePressed,
    this.betaPlatforms,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320, // fixed max width for mini cards
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF151921),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFFA0A0A0),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: technologies
                .map(
                  (tech) => Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF9D5CFF).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: const Color(0xFF9D5CFF).withValues(alpha: 0.3),
                      ),
                    ),
                    child: Text(
                      tech,
                      style: const TextStyle(
                        color: Color(0xFF9D5CFF),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 24),
          if (onCodePressed != null)
            InkWell(
              onTap: onCodePressed,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.code,
                    color: Color(0xFFC4B5FD),
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      AppLocalizations.of(context).btnViewCode,
                      style: const TextStyle(
                        color: Color(0xFFC4B5FD),
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          if (betaPlatforms != null) ...[
            if (onCodePressed != null) const SizedBox(height: 12),
            InkWell(
              onTap: () => showBetaRequestSheet(
                context,
                projectName: title,
                platforms: betaPlatforms!,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.rocket_launch,
                    color: Color(0xFF4ADE80),
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      AppLocalizations.of(context).btnJoinBeta,
                      style: const TextStyle(
                        color: Color(0xFF4ADE80),
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
