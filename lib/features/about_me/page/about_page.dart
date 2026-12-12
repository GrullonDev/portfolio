import 'package:flutter/material.dart';

import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:portafolio_app/utils/widgets/responsive/responsive.dart';
import 'package:portafolio_app/utils/widgets/section_header.dart';

/// One role in the compact experience list.
class ExperienceRole {
  const ExperienceRole({
    required this.title,
    required this.company,
    required this.period,
    required this.summary,
  });

  final String title;
  final String company;
  final String period;
  final String summary;
}

/// "Sobre mí / About me": short bio, at most three roles and a two-line
/// stack. The full CV stays in the footer.
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  static List<ExperienceRole> rolesFor(AppLocalizations t) => [
        ExperienceRole(
          title: t.expTropigasRole,
          company: t.expTropigasCompany,
          period: t.expTropigasPeriod,
          summary: t.expTropigasSummary,
        ),
        ExperienceRole(
          title: t.expFreelanceRole,
          company: t.expFreelanceCompany,
          period: t.expFreelancePeriod,
          summary: t.expFreelanceSummary,
        ),
        ExperienceRole(
          title: t.expIndieRole,
          company: t.expIndieCompany,
          period: t.expIndiePeriod,
          summary: t.expIndieSummary,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final isMobile = Responsive.isMobile(context);

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: isMobile ? 400 : 760),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(title: t.aboutTitle, intro: t.aboutBio),
            const SizedBox(height: 40),
            _SubHeading(t.expSectionTitle),
            const SizedBox(height: 8),
            for (final role in rolesFor(t)) _RoleTile(role),
            const SizedBox(height: 32),
            _SubHeading(t.aboutStackTitle),
            const SizedBox(height: 16),
            _StackLine(
              label: t.aboutStackMobileLabel,
              value: t.aboutStackMobile,
            ),
            const SizedBox(height: 12),
            _StackLine(
              label: t.aboutStackBackendLabel,
              value: t.aboutStackBackend,
            ),
          ],
        ),
      ),
    );
  }
}

class _SubHeading extends StatelessWidget {
  const _SubHeading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _RoleTile extends StatelessWidget {
  const _RoleTile(this.role);

  final ExperienceRole role;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            role.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${role.company} · ${role.period}',
            style: const TextStyle(fontSize: 15, color: Color(0xFFC4B5FD)),
          ),
          const SizedBox(height: 8),
          Text(
            role.summary,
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

class _StackLine extends StatelessWidget {
  const _StackLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$label: ',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          TextSpan(text: value),
        ],
      ),
      style: const TextStyle(
        fontSize: 15,
        height: 1.5,
        color: Color(0xFFD1D5DB),
      ),
    );
  }
}
