import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

import 'package:portafolio_app/features/catalog/data/portfolio_catalog.dart';
import 'package:portafolio_app/features/catalog/domain/catalog_entry.dart';
import 'package:portafolio_app/features/catalog/presentation/catalog_section.dart';
import 'package:portafolio_app/features/catalog/presentation/catalog_strings.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:portafolio_app/utils/const/images_assets.dart';
import 'package:portafolio_app/utils/widgets/app_screenshot.dart';
import 'package:portafolio_app/utils/widgets/focus_ring.dart';
import 'package:portafolio_app/utils/widgets/section_header.dart';

/// Content for one featured case. Every claim here must be checkable from the
/// linked public repository. The name and how to try the app come from the
/// catalog entry, so the case and its product card cannot disagree.
class FeaturedCase {
  const FeaturedCase({
    required this.catalogId,
    required this.summary,
    required this.problem,
    required this.contribution,
    required this.result,
    required this.imagePath,
    required this.repoUrl,
    required this.technologies,
  });

  final CatalogId catalogId;
  final String summary;
  final String problem;
  final String contribution;
  final String result;
  final String imagePath;
  final String repoUrl;
  final List<String> technologies;
}

class FeaturedCasesSection extends StatelessWidget {
  const FeaturedCasesSection({super.key, required this.catalog});

  /// Used to show each case's access and to jump to its catalog card.
  final CatalogController catalog;

  static List<FeaturedCase> casesFor(AppLocalizations t) => [
        FeaturedCase(
          catalogId: CatalogId.finanzasMaestras,
          summary: t.projectFinanceDesc,
          problem: t.caseFinanceProblem,
          contribution: t.caseFinanceContribution,
          result: t.caseFinanceResult,
          imagePath: ImageAssets.reports,
          repoUrl: 'https://github.com/GrullonDev/PersonalFinance',
          technologies: const ['Flutter', 'Firebase', 'BLoC', 'Hive'],
        ),
        FeaturedCase(
          catalogId: CatalogId.pomodoroFocus,
          summary: t.projectPomodoroDesc,
          problem: t.casePomodoroProblem,
          contribution: t.casePomodoroContribution,
          result: t.casePomodoroResult,
          imagePath: ImageAssets.pomodoroSession,
          repoUrl: 'https://github.com/GrullonDev/pomodoro',
          technologies: const ['Flutter', 'BLoC', 'Firebase Auth'],
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000),
        child: Column(
          children: [
            SectionHeader(title: t.casesTitle, intro: t.casesIntro),
            const SizedBox(height: 32),
            for (final item in casesFor(t)) ...[
              FeaturedCaseCard(item: item, catalog: catalog),
              const SizedBox(height: 24),
            ],
          ],
        ),
      ),
    );
  }
}

class FeaturedCaseCard extends StatelessWidget {
  const FeaturedCaseCard({
    super.key,
    required this.item,
    required this.catalog,
  });

  final FeaturedCase item;
  final CatalogController catalog;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF151921),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF7B61FF).withValues(alpha: 0.3),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 640;
          final screenshot = SizedBox(
            width: wide ? 200 : 150,
            child: AppScreenshot(
              imagePath: item.imagePath,
              semanticLabel: t.caseScreenshotLabel(item.catalogId.name(t)),
              fallbackMessage: t.caseScreenshotFallback,
            ),
          );
          final details = _CaseDetails(item: item, catalog: catalog);

          if (wide) {
            return Padding(
              padding: const EdgeInsets.all(32),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  screenshot,
                  const SizedBox(width: 36),
                  Expanded(child: details),
                ],
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: screenshot),
                const SizedBox(height: 24),
                details,
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CaseDetails extends StatelessWidget {
  const _CaseDetails({required this.item, required this.catalog});

  final FeaturedCase item;
  final CatalogController catalog;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final entry = catalogEntry(item.catalogId);
    final access = entry.inDevelopment
        ? t.catalogInDevelopment
        : entry.links.map((link) => link.kind.label(t)).join(' · ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            item.catalogId.name(t),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          item.summary,
          style: const TextStyle(fontSize: 15, color: Color(0xFFB4B4C0)),
        ),
        const SizedBox(height: 20),
        _CaseBlock(label: t.caseLabelProblem, text: item.problem),
        _CaseBlock(label: t.caseLabelContribution, text: item.contribution),
        _CaseBlock(
          label: t.caseLabelResult,
          text: item.result,
          icon: Icons.check_circle_outline,
          accent: const Color(0xFFC4B5FD),
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final tech in item.technologies) _TechTag(tech),
          ],
        ),
        const SizedBox(height: 16),
        _CaseBlock(label: t.caseAccessLabel, text: access),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _LinkButton(
              icon: const FaIcon(FontAwesomeIcons.github, size: 16),
              label: t.caseActionCode,
              url: item.repoUrl,
            ),
            if (!entry.inDevelopment)
              FilledButton.icon(
                onPressed: () => catalog.reveal(item.catalogId),
                icon: const Icon(Icons.arrow_downward, size: 18),
                label: Text(t.caseTryCta),
                style: withFocusRing(
                  FilledButton.styleFrom(
                    backgroundColor: kCtaFill,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _CaseBlock extends StatelessWidget {
  const _CaseBlock({
    required this.label,
    required this.text,
    this.icon,
    this.accent = const Color(0xFFB9A7FF),
  });

  final String label;
  final String text;
  final IconData? icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 16, color: accent),
                const SizedBox(width: 6),
              ],
              Flexible(
                child: Text(
                  label.toUpperCase(),
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 1.1,
                    fontWeight: FontWeight.w800,
                    color: accent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            text,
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

class _TechTag extends StatelessWidget {
  const _TechTag(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF9D5CFF).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: const Color(0xFF9D5CFF).withValues(alpha: 0.3),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFFC4B5FD),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _LinkButton extends StatelessWidget {
  const _LinkButton({
    required this.icon,
    required this.label,
    required this.url,
  });

  final Widget icon;
  final String label;
  final String url;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () => url_launcher.launchUrl(Uri.parse(url)),
      icon: icon,
      label: Text(label),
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
    );
  }
}
