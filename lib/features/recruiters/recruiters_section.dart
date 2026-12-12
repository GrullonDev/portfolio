import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import 'package:portafolio_app/bloc/logic.dart';
import 'package:portafolio_app/features/recruiters/ai_engineering_block.dart';
import 'package:portafolio_app/features/recruiters/engineering_decision_block.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:portafolio_app/utils/widgets/focus_ring.dart';

/// Public GitHub profile, the same one the footer links to.
const kGitHubProfileUrl = 'https://github.com/GrullonDev';

/// Path of the shareable link that opens the page at this section.
const kRecruitersPath = '/recruiters';

/// Compact summary for recruiters, placed just above the footer CV. It only
/// repeats facts already on the site (role, location, remote work, languages,
/// availability) and reuses the existing CV, GitHub and contact actions.
class RecruitersSection extends StatelessWidget {
  const RecruitersSection({
    super.key,
    required this.onContact,
    this.headingFocus,
  });

  /// Moves to the contact form, like the hero's primary action.
  final VoidCallback onContact;

  /// Focus for the heading. The page focuses it when the section is opened
  /// from its link: the heading is always on screen at that point, and the
  /// next Tab reaches the CV action.
  final FocusNode? headingFocus;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final logic = context.read<PortfolioLogic>();
    final facts = [
      t.recruitersFactLocation,
      t.recruitersFactRemote,
      t.recruitersFactLanguages,
      t.homeAvailableStatus,
    ];

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF151921),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFF7B61FF).withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Focus(
                focusNode: headingFocus,
                child: Builder(
                  builder: (context) {
                    final focused = Focus.of(context).hasFocus;
                    return Container(
                      // Visible outline while the heading holds focus.
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: focused ? Colors.white : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Semantics(
                        header: true,
                        child: Text(
                          t.recruitersTitle,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Text(
                t.heroRole,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFB9A7FF),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                t.recruitersSupport,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: Color(0xFFD1D5DB),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  FilledButton.icon(
                    onPressed: logic.downloadCV,
                    icon: const Icon(Icons.download, size: 18),
                    label: Text(t.btnDownloadCV),
                    style: withFocusRing(
                      FilledButton.styleFrom(
                        backgroundColor: kCtaFill,
                        foregroundColor: Colors.white,
                        shape: _shape,
                        padding: _padding,
                      ),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => logic.launchURL(kGitHubProfileUrl),
                    icon: const FaIcon(FontAwesomeIcons.github, size: 16),
                    label: Text(t.recruitersGitHub),
                    style: _outlined,
                  ),
                  OutlinedButton.icon(
                    onPressed: onContact,
                    icon: const Icon(Icons.mail_outline, size: 18),
                    label: Text(t.recruitersContact),
                    style: _outlined,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              for (final fact in facts)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 3),
                        child: ExcludeSemantics(
                          child: Icon(
                            Icons.check,
                            size: 16,
                            color: Color(0xFFC4B5FD),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          fact,
                          style: const TextStyle(
                            fontSize: 15,
                            height: 1.4,
                            color: Color(0xFFD1D5DB),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 24),
              const Divider(color: Colors.white12, height: 1),
              const SizedBox(height: 24),
              const AiEngineeringBlock(),
              const SizedBox(height: 24),
              const Divider(color: Colors.white12, height: 1),
              const SizedBox(height: 24),
              const EngineeringDecisionBlock(),
            ],
          ),
        ),
      ),
    );
  }

  static final _shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(8),
  );
  static const _padding = EdgeInsets.symmetric(horizontal: 16, vertical: 14);
  static final _outlined = withFocusRing(
    OutlinedButton.styleFrom(
      foregroundColor: Colors.white,
      shape: _shape,
      padding: _padding,
    ),
    idle: const BorderSide(color: Colors.white24),
  );
}
