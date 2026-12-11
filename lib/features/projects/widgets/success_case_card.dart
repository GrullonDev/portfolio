import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

import 'package:portafolio_app/l10n/app_localizations.dart';

// Prosystem Security, a corporate security product. Its source is private,
// so the CTA requests a guided demo instead of linking to code.
class SuccessCaseCard extends StatelessWidget {
  static const _accent = Color(0xFF4ADE80);

  const SuccessCaseCard({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final demoUri = Uri.parse(
      'https://wa.me/+50242909548?text=${Uri.encodeComponent(t.prosystemDemoMessage)}',
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFF151921),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _accent.withValues(alpha: 0.4)),
      ),
      child: _Info(onDemo: () => url_launcher.launchUrl(demoUri)),
    );
  }
}

class _Info extends StatelessWidget {
  final VoidCallback onDemo;

  const _Info({required this.onDemo});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _Pill(Icons.business, t.prosystemBadgeEnterprise),
          ],
        ),
        const SizedBox(height: 24),
        const Wrap(
          spacing: 12,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Icon(Icons.shield, color: SuccessCaseCard._accent, size: 36),
            Text(
              'Prosystem Security',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          t.prosystemDescription,
          style: const TextStyle(
            fontSize: 17,
            height: 1.5,
            color: Color(0xFFD1D5DB),
          ),
        ),
        const SizedBox(height: 24),
        for (final f in [
          t.prosystemFeatureAccess,
          t.prosystemFeatureAudit,
          t.prosystemFeatureEncryption,
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.lock,
                    size: 18, color: SuccessCaseCard._accent),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    f,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Color(0xFFD1D5DB),
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        Text(
          t.prosystemPrivateNote,
          style: const TextStyle(fontSize: 14, color: Color(0xFFB4B4C0)),
        ),
        const SizedBox(height: 20),
        OutlinedButton.icon(
          onPressed: onDemo,
          icon: const Icon(Icons.play_circle_outline),
          label: Text(t.prosystemCta),
          style: OutlinedButton.styleFrom(
            foregroundColor: SuccessCaseCard._accent,
            side: const BorderSide(color: SuccessCaseCard._accent),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  final IconData icon;
  final String text;

  const _Pill(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    const color = SuccessCaseCard._accent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              style: const TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
