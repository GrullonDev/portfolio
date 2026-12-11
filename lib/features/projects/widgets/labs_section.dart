import 'package:flutter/material.dart';

import 'package:portafolio_app/features/projects/widgets/featured_labs_card.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:portafolio_app/utils/widgets/responsive/responsive.dart';
import 'package:portafolio_app/utils/widgets/section_header.dart';

/// DevGrullon Labs' fixed-price website package, kept apart from the
/// services and products so it is not mistaken for either.
class LabsSection extends StatelessWidget {
  const LabsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: Responsive.isMobile(context) ? 400 : 950,
        ),
        child: Column(
          children: [
            SectionHeader(
              title: t.labsSectionTitle,
              intro: t.labsSectionIntro,
            ),
            const SizedBox(height: 32),
            const FeaturedLabsCard(),
          ],
        ),
      ),
    );
  }
}
