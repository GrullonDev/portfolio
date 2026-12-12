import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:portafolio_app/utils/language/language_provider.dart';
import 'package:portafolio_app/utils/theme_switcher/theme_switcher.dart';
import 'package:portafolio_app/utils/const/images_assets.dart';

const _kPrimary = Color(0xFF8B5CF6);
const _kBg = Color(0xFF0F172A);

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, required this.onContact, this.onRecruiters});

  final VoidCallback onContact;

  /// Scrolls to the recruiter summary. Hidden when null.
  final VoidCallback? onRecruiters;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 400;
    final t = AppLocalizations.of(context);

    return Container(
      decoration: BoxDecoration(
        color: _kBg.withValues(alpha: 0.95),
        border: const Border(
          bottom: BorderSide(color: Color(0xFF1E293B), width: 1),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: kToolbarHeight,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 24),
            child: Row(
              children: [
                // Logo "JG" + Name
                _LogoBrand(showName: !compact),
                // The actions take the remaining width; only the Contact
                // label may shrink, so nothing overflows on narrow screens or
                // with large text.
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (onRecruiters != null)
                        width < 600
                            ? IconButton(
                                tooltip: t.recruitersTitle,
                                onPressed: onRecruiters,
                                icon: const Icon(
                                  Icons.badge_outlined,
                                  color: Colors.white,
                                ),
                              )
                            : TextButton(
                                onPressed: onRecruiters,
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.white,
                                ),
                                child: Text(t.recruitersTitle),
                              ),
                      Flexible(
                        child: TextButton(
                          onPressed: onContact,
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.white,
                          ),
                          child: Text(
                            t.navContact,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'ES / EN',
                        onPressed: () =>
                            context.read<LanguageProvider>().toggle(),
                        icon: const Icon(Icons.translate, color: Colors.white),
                      ),
                      const ThemeSwitcher(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);
}

class _LogoBrand extends StatelessWidget {
  const _LogoBrand({required this.showName});

  final bool showName;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Since it's a single page, tapping the logo could scroll to top.
        // For now, we just leave it or use a default action if needed.
        // We can just remove the navigateTo or keep it to reload the page.
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(
                ImageAssets.logo,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: _kPrimary,
                  alignment: Alignment.center,
                  child: const Text(
                    'JG',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
            if (showName) const SizedBox(width: 12),
            if (showName)
              Text(
                'GrullonDev',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
