import 'package:flutter/material.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:portafolio_app/features/services/widgets/service_category_card.dart';
import 'package:portafolio_app/features/services/widgets/tech.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:portafolio_app/utils/widgets/responsive/responsive.dart';
import 'package:portafolio_app/utils/widgets/section_header.dart';

/// Services grouped by where the client's product is today: launching an
/// app, improving an existing one, or building the software around it.
class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: Responsive.isMobile(context) ? 400 : 1500,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            children: [
              SectionHeader(title: t.servicesTitle, intro: t.servicesIntro),
              const SizedBox(height: 40),
              Wrap(
                spacing: 20,
                runSpacing: 20,
                alignment: WrapAlignment.center,
                children: [
                  ServiceCategoryCard(
                    icon: Icons.rocket_launch_outlined,
                    title: t.serviceLaunchTitle,
                    bullets: [
                      t.serviceLaunchBullet1,
                      t.serviceLaunchBullet2,
                      t.serviceLaunchBullet3,
                      t.serviceLaunchBullet4,
                    ],
                    techs: const [
                      Tech(label: 'Flutter', icon: Icon(Icons.flutter_dash)),
                      Tech(
                          label: 'Kotlin',
                          icon: FaIcon(FontAwesomeIcons.android)),
                      Tech(
                          label: 'SwiftUI',
                          icon: FaIcon(FontAwesomeIcons.apple)),
                      Tech(label: 'Firebase', icon: Icon(Icons.cloud)),
                    ],
                  ),
                  ServiceCategoryCard(
                    icon: Icons.speed,
                    title: t.serviceImproveTitle,
                    bullets: [
                      t.serviceImproveBullet1,
                      t.serviceImproveBullet2,
                      t.serviceImproveBullet3,
                      t.serviceImproveBullet4,
                    ],
                    techs: [
                      const Tech(label: 'DevTools', icon: Icon(Icons.speed)),
                      Tech(
                        label: t.serviceTechTesting,
                        icon: const Icon(Icons.bug_report),
                      ),
                      const Tech(label: 'CI/CD', icon: Icon(Icons.merge_type)),
                    ],
                  ),
                  ServiceCategoryCard(
                    icon: Icons.hub_outlined,
                    title: t.serviceCustomTitle,
                    bullets: [
                      t.serviceCustomBullet1,
                      t.serviceCustomBullet2,
                      t.serviceCustomBullet3,
                      t.serviceCustomBullet4,
                    ],
                    techs: const [
                      Tech(
                          label: 'Node.js',
                          icon: FaIcon(FontAwesomeIcons.nodeJs)),
                      Tech(label: 'NestJS', icon: Icon(Icons.architecture)),
                      Tech(label: 'GraphQL', icon: Icon(Icons.share)),
                      Tech(label: 'ESC/POS', icon: Icon(Icons.print)),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
