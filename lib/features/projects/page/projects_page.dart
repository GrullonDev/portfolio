import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:portafolio_app/bloc/logic.dart';
import 'package:portafolio_app/features/projects/widgets/beta_request_sheet.dart';
import 'package:portafolio_app/features/projects/widgets/mini_project_card.dart';
import 'package:portafolio_app/features/projects/widgets/success_case_card.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:portafolio_app/utils/widgets/focus_ring.dart';
import 'package:portafolio_app/utils/widgets/responsive/responsive.dart';
import 'package:portafolio_app/utils/widgets/section_header.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

/// Jorge's own products and the betas visitors can join. Personal Finance and
/// Pomodoro are shown above as featured cases, so they are not repeated here.
class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final isMobile = Responsive.isMobile(context);

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: isMobile ? 400 : 1050),
        child: Column(
          children: [
            SectionHeader(title: t.productsTitle, intro: t.productsIntro),
            const SizedBox(height: 40),
            const SuccessCaseCard(),
            const SizedBox(height: 24),
            Wrap(
              spacing: 24,
              runSpacing: 24,
              alignment: WrapAlignment.center,
              children: [
                MiniProjectCard(
                  title: t.projectFitmotivName,
                  subtitle: t.projectFitmotivDesc,
                  technologies: const ['Flutter', 'Rive', 'Firebase'],
                  betaPlatforms: const [
                    BetaPlatform.android,
                    BetaPlatform.ios,
                  ],
                ),
                MiniProjectCard(
                  title: t.projectYellowFlowersName,
                  subtitle: t.projectYellowFlowersDesc,
                  technologies: const ['Flutter', 'Animations', 'Custom Paint'],
                  onCodePressed: () => url_launcher.launchUrl(
                    Uri.parse('https://github.com/GrullonDev/YellowFlowers'),
                  ),
                  betaPlatforms: const [
                    BetaPlatform.android,
                    BetaPlatform.ios,
                  ],
                ),
                MiniProjectCard(
                  title: t.eduPlayTitle,
                  subtitle: t.eduPlayDesc,
                  technologies: const ['Flutter', 'Firebase', 'REST API'],
                  betaPlatforms: const [BetaPlatform.web],
                ),
              ],
            ),
            const SizedBox(height: 40),
            Text(
              t.productsGithubNote,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Color(0xFFB4B4C0)),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => context
                  .read<PortfolioLogic>()
                  .launchURL('https://github.com/GrullonDev'),
              style: ElevatedButton.styleFrom(
                backgroundColor: kCtaFill,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              icon: const Icon(Icons.code),
              label: Text(
                t.productsGithubCta,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
