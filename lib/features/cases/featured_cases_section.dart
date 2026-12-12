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
/// One screenshot of a case, captured with demo data.
class CaseShot {
  const CaseShot({
    required this.imagePath,
    required this.caption,
    required this.description,
    required this.aspectRatio,
  });

  final String imagePath;

  /// Width / height of the image file, reserved before it loads.
  final double aspectRatio;

  /// Short visible caption.
  final String caption;

  /// Full accessible description of what the image shows.
  final String description;
}

/// An engineering decision and a public link to the code that backs it.
class CaseDecision {
  const CaseDecision({required this.text, required this.evidenceUrl});

  final String text;
  final String evidenceUrl;
}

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
    this.gallery = const [],
    this.galleryLabel,
    this.decision,
  });

  final CatalogId catalogId;
  final String summary;
  final String problem;
  final String contribution;
  final String result;
  final String imagePath;
  final String repoUrl;
  final List<String> technologies;

  /// When not empty, replaces [imagePath] with a row of demo screenshots.
  final List<CaseShot> gallery;

  /// Says what the gallery images are (for example, illustrative previews).
  final String? galleryLabel;
  final CaseDecision? decision;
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
          technologies: const [
            'Flutter',
            'Firebase',
            'BLoC',
            'Hive',
            'Clean Architecture',
          ],
          gallery: [
            CaseShot(
              imagePath: ImageAssets.financeDemo1,
              caption: t.caseFinanceShot1,
              description: t.caseFinanceShot1Desc,
              aspectRatio: 786 / 1224,
            ),
            CaseShot(
              imagePath: ImageAssets.financeDemo2,
              caption: t.caseFinanceShot2,
              description: t.caseFinanceShot2Desc,
              aspectRatio: 786 / 600,
            ),
            CaseShot(
              imagePath: ImageAssets.financeDemo3,
              caption: t.caseFinanceShot3,
              description: t.caseFinanceShot3Desc,
              aspectRatio: 786 / 780,
            ),
          ],
          galleryLabel: t.caseFinanceGalleryLabel,
          decision: CaseDecision(
            text: t.caseFinanceDecision,
            evidenceUrl: 'https://github.com/GrullonDev/PersonalFinance/blob/'
                'main/test/features/quick_finance/data/mappers/'
                'legacy_transaction_mapper_test.dart',
          ),
        ),
        FeaturedCase(
          catalogId: CatalogId.pomodoroFocus,
          summary: t.projectPomodoroDesc,
          problem: t.casePomodoroProblem,
          contribution: t.casePomodoroContribution,
          result: t.casePomodoroResult,
          imagePath: ImageAssets.pomodoroSession,
          repoUrl: 'https://github.com/GrullonDev/pomodoro',
          technologies: const [
            'Flutter',
            'BLoC',
            'Firebase Auth',
            'Clean Architecture',
          ],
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
          final details = _CaseDetails(item: item, catalog: catalog);

          if (item.gallery.isNotEmpty) {
            return Padding(
              padding: EdgeInsets.all(wide ? 32 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  details,
                  const SizedBox(height: 24),
                  if (item.galleryLabel case final label?) ...[
                    Row(
                      children: [
                        const ExcludeSemantics(
                          child: Icon(
                            Icons.photo_library_outlined,
                            size: 16,
                            color: Color(0xFFC4B5FD),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            label,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFC4B5FD),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                  _CaseGallery(shots: item.gallery),
                ],
              ),
            );
          }

          final screenshot = SizedBox(
            width: wide ? 200 : 150,
            child: AppScreenshot(
              imagePath: item.imagePath,
              semanticLabel: t.caseScreenshotLabel(item.catalogId.name(t)),
              fallbackMessage: t.caseScreenshotFallback,
            ),
          );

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
        if (item.decision case final decision?) ...[
          _CaseBlock(
            label: t.caseLabelDecision,
            text: decision.text,
            icon: Icons.account_tree_outlined,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _LinkButton(
              icon: const FaIcon(FontAwesomeIcons.github, size: 16),
              label: t.caseDecisionEvidence,
              url: decision.evidenceUrl,
            ),
          ),
        ],
        const SizedBox(height: 4),
        Text(
          t.toolsUsedLabel,
          style: const TextStyle(fontSize: 13, color: Color(0xFFB4B4C0)),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [for (final tech in item.technologies) _TechTag(tech)],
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

/// Demo screens of one case, cropped to their content: one per row on
/// phones so the text inside stays readable, three across on wide layouts.
class _CaseGallery extends StatelessWidget {
  const _CaseGallery({required this.shots});

  final List<CaseShot> shots;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 20.0;
        final columns = constraints.maxWidth >= 600 ? 3 : 1;
        final width = columns == 1
            ? constraints.maxWidth.clamp(0.0, 360.0)
            : (constraints.maxWidth - gap * (columns - 1)) / columns;

        return Wrap(
          spacing: gap,
          runSpacing: 24,
          children: [
            for (final shot in shots)
              SizedBox(
                width: width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      shot.caption,
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.4,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    AppScreenshot(
                      imagePath: shot.imagePath,
                      semanticLabel: shot.description,
                      fallbackMessage: t.caseScreenshotFallback,
                      phoneFrame: false,
                      aspectRatio: shot.aspectRatio,
                    ),
                  ],
                ),
              ),
          ],
        );
      },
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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        idle: const BorderSide(color: Colors.white24),
      ),
    );
  }
}
