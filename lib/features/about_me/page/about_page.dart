import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:portafolio_app/features/about_me/widgets/certifications_section.dart';
import 'package:portafolio_app/features/about_me/widgets/experience_timeline.dart';
import 'package:portafolio_app/features/about_me/widgets/skills_grid.dart';
import 'package:portafolio_app/features/projects/widgets/enterprise_project_card.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:portafolio_app/utils/widgets/responsive/responsive.dart';
import 'package:portafolio_app/utils/widgets/section_header.dart';
import 'package:portafolio_app/utils/widgets/social_media/social_icon.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final isMobile = Responsive.isMobile(context);

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: isMobile ? 400 : 950,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SectionHeader(title: t.aboutTitle),
              const SizedBox(height: 32),
              Text(
                t.aboutBio,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFFA0A0A0),
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 60),

              // Trajectory / Journey
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  t.aboutTrajectoryTitle,
                  style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
              const SizedBox(height: 32),
              _ImpactLine(t.aboutImpact1),
              _ImpactLine(t.aboutImpact2),
              _ImpactLine(t.aboutImpact3),

              const SizedBox(height: 60),
              const Divider(color: Colors.white10),
              const SizedBox(height: 60),

              // Experience Timeline
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '💼 ${t.expSectionTitle}',
                  style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
              const SizedBox(height: 40),
              const ExperienceTimeline(),

              const SizedBox(height: 60),
              const Divider(color: Colors.white10),
              const SizedBox(height: 60),

              // Client work (moved here from the projects section)
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  t.clientWorkTitle,
                  style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  t.clientWorkIntro,
                  style:
                      const TextStyle(fontSize: 16, color: Color(0xFFA0A0A0)),
                ),
              ),
              const SizedBox(height: 32),
              const _ClientWork(),

              const SizedBox(height: 60),
              const Divider(color: Colors.white10),
              const SizedBox(height: 60),

              // Technologies
              const SkillsGrid(),

              const SizedBox(height: 60),
              const Divider(color: Colors.white10),
              const SizedBox(height: 60),

              // Certifications
              const CertificationsSection(),

              const SizedBox(height: 80),

              // Social Media Section
              Container(
                padding: const EdgeInsets.symmetric(vertical: 60),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF1B202D),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  children: [
                    Text(
                      t.aboutConnectTitle,
                      style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    const SizedBox(height: 32),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SocialIcon(
                          icon: FontAwesomeIcons.github,
                          url: 'https://github.com/GrullonDev',
                        ),
                        SocialIcon(
                          icon: FontAwesomeIcons.linkedin,
                          url:
                              'https://www.linkedin.com/in/jorgeluisgrullonmarroquin/',
                        ),
                        SocialIcon(
                          icon: FontAwesomeIcons.instagram,
                          url: 'https://www.instagram.com/jorgegrullondev',
                        ),
                        SocialIcon(
                          icon: FontAwesomeIcons.tiktok,
                          url: 'https://www.tiktok.com/@grullondev',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ImpactLine extends StatelessWidget {
  const _ImpactLine(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    const color = Color(0xFF7B61FF);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, color: color, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 18, color: Color(0xFFA0A0A0)),
            ),
          ),
        ],
      ),
    );
  }
}

class _ClientWork extends StatelessWidget {
  const _ClientWork();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Column(
      children: [
        EnterpriseProjectCard(
          title: t.projectParroquiaName,
          subtitle: t.projectParroquiaDesc,
          contribution: t.projectParroquiaContribution,
          objective: t.projectParroquiaObjective,
          challenges: t.projectParroquiaChallenges,
          solution: t.projectParroquiaSolution,
          technologies: const ['Angular', 'NestJS', 'PostgreSQL', 'Docker'],
          trailingIcon: const Icon(Icons.business, color: Color(0xFF9D5CFF)),
        ),
        const SizedBox(height: 24),
        EnterpriseProjectCard(
          title: t.projectATSTitle,
          subtitle: t.projectATSDesc,
          contribution: t.projectATSContribution,
          objective: t.projectATSO,
          challenges: t.projectATSC,
          technologies: const ['React Native', 'AWS'],
          trailingIcon: const Icon(Icons.badge, color: Color(0xFF9D5CFF)),
          actions: const [ConfidentialBadge()],
        ),
        const SizedBox(height: 24),
        EnterpriseProjectCard(
          title: t.projectLunaHubName,
          subtitle: t.projectLunaHubDesc,
          contribution: t.projectLunaHubContribution,
          objective: t.projectLunaHubObjective,
          challenges: t.projectLunaHubChallenges,
          technologies: const ['Flutter', 'Node.js', 'MongoDB', 'Stripe'],
          trailingIcon:
              const Icon(Icons.shopping_bag, color: Color(0xFF9D5CFF)),
          actions: const [ConfidentialBadge()],
        ),
      ],
    );
  }
}
