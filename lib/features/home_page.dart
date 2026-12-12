import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import 'package:portafolio_app/bloc/logic.dart';
import 'package:portafolio_app/features/about_me/page/about_page.dart';
import 'package:portafolio_app/features/cases/featured_cases_section.dart';
import 'package:portafolio_app/features/catalog/presentation/catalog_section.dart';
import 'package:portafolio_app/features/contact/contact_page.dart';
import 'package:portafolio_app/features/projects/widgets/labs_section.dart';
import 'package:portafolio_app/features/recruiters/recruiters_section.dart';
import 'package:portafolio_app/features/services/page/services_page.dart';
import 'package:portafolio_app/features/testimonials/domain/testimonial_repository.dart';
import 'package:portafolio_app/features/testimonials/testimonials_section.dart';
import 'package:portafolio_app/l10n/app_localizations.dart';
import 'package:portafolio_app/utils/app_bar/custom_app_bar.dart';
import 'package:portafolio_app/utils/const/images_assets.dart';
import 'package:portafolio_app/utils/image/asset_image.dart';
import 'package:portafolio_app/utils/widgets/app_screenshot.dart';
import 'package:portafolio_app/utils/widgets/focus_ring.dart';
import 'package:portafolio_app/utils/widgets/footer.dart';
import 'package:portafolio_app/utils/widgets/responsive/responsive.dart';

/// Sections the page can open at when reached from a shareable link.
enum HomeSection { top, recruiters }

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    this.testimonialRepository,
    this.initialSection = HomeSection.top,
  });

  /// Injected in tests; defaults to Firestore inside [TestimonialsSection].
  final TestimonialRepository? testimonialRepository;

  /// Set by the `/recruiters` route to open the page at that section.
  final HomeSection initialSection;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _contactNameFocus = FocusNode();
  final _catalog = CatalogController();
  final _recruitersKey = GlobalKey();

  /// The recruiter heading, focused when the section opens.
  final _recruitersFocus = FocusNode(debugLabel: 'recruiters heading');

  /// True from opening the recruiter section until the visitor scrolls,
  /// taps or presses a key. While true, the section is re-aligned whenever
  /// the page's height changes (images decoding, fonts, testimonials
  /// arriving), so a direct /#/recruiters load still ends on its heading.
  bool _anchorRecruiters = false;
  bool _alignScheduled = false;

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
    if (widget.initialSection == HomeSection.recruiters) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _openRecruiters());
    }
  }

  void _openRecruiters() {
    if (_recruitersKey.currentContext == null || !mounted) return;

    _anchorRecruiters = true;
    _alignRecruiters();
    // Focus the heading, which is on screen once aligned (an action below it
    // may not be, at 320 px with large text). Focusing can scroll on its
    // own, so align again after that frame.
    _recruitersFocus.requestFocus();
    _scheduleAlign();
  }

  void _alignRecruiters() {
    final target = _recruitersKey.currentContext;
    if (!_anchorRecruiters || target == null || !mounted) return;
    Scrollable.ensureVisible(target);
  }

  void _scheduleAlign() {
    if (_alignScheduled) return;
    _alignScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _alignScheduled = false;
      _alignRecruiters();
    });
  }

  void _releaseAnchor() => _anchorRecruiters = false;

  bool _onKey(KeyEvent event) {
    // Key-down only: the key-up of the key that opened the section must not
    // cancel it.
    if (event is KeyDownEvent) _releaseAnchor();
    return false;
  }

  bool _onScrollNotification(Notification notification) {
    if (notification is ScrollMetricsNotification && _anchorRecruiters) {
      _scheduleAlign();
    } else if (notification is UserScrollNotification &&
        notification.direction != ScrollDirection.idle) {
      _releaseAnchor();
    }
    return false;
  }

  void _openContact() {
    final target = _contactNameFocus.context;
    if (target == null) return;
    _releaseAnchor();

    _contactNameFocus.requestFocus();
    Scrollable.ensureVisible(target, alignment: 0.1);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    _contactNameFocus.dispose();
    _recruitersFocus.dispose();
    _catalog.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isMobile = Responsive.isMobile(context);
    final sectionGap = isMobile ? 56.0 : 80.0;

    return Scaffold(
      backgroundColor: const Color(0xFF0B0D17),
      appBar: CustomAppBar(
        onContact: _openContact,
        onRecruiters: _openRecruiters,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 0.8,
                  colors: [Color(0xFF231C4A), Color(0xFF0B0D17)],
                  stops: [0.0, 1.0],
                ),
              ),
            ),
          ),
          const Positioned.fill(child: _SiteBackgroundWatermark()),
          Listener(
            onPointerDown: (_) => _releaseAnchor(),
            onPointerSignal: (_) => _releaseAnchor(),
            child: NotificationListener<Notification>(
              onNotification: _onScrollNotification,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: screenWidth),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: isMobile ? 24 : 64,
                        ),
                        child: Column(
                          children: [
                            HeroSection(onContact: _openContact),
                            SizedBox(height: sectionGap),
                            FeaturedCasesSection(catalog: _catalog),
                            SizedBox(height: sectionGap),
                            const ServicesPage(),
                            SizedBox(height: sectionGap),
                            ContactPage(nameFocus: _contactNameFocus),
                            SizedBox(height: sectionGap),
                            CatalogSection(controller: _catalog),
                            SizedBox(height: sectionGap),
                            const LabsSection(),
                            SizedBox(height: sectionGap),
                            TestimonialsSection(
                              repository: widget.testimonialRepository,
                            ),
                            SizedBox(height: sectionGap),
                            const AboutPage(),
                            SizedBox(height: sectionGap),
                            RecruitersSection(
                              key: _recruitersKey,
                              onContact: _openContact,
                              headingFocus: _recruitersFocus,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Footer(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// First screen: who Jorge is, what he builds, one real app screenshot and
/// the two contact actions.
class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onContact});

  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1100),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            if (width < 700) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _HeroText(width: width, onContact: onContact),
                  const SizedBox(height: 40),
                  const Center(child: _HeroScreenshot(width: 210)),
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: _HeroText(width: width, onContact: onContact),
                ),
                SizedBox(width: width < 1000 ? 40 : 72),
                _HeroScreenshot(width: width < 1000 ? 230 : 280),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  const _HeroText({required this.width, required this.onContact});

  final double width;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final compact = width < 360;
    final headlineSize = compact
        ? 25.0
        : width < 700
            ? 32.0
            : width < 1000
                ? 38.0
                : 50.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Identity(avatarSize: compact ? 44 : 52),
        SizedBox(height: compact ? 14 : 20),
        Semantics(
          header: true,
          child: Text(
            t.heroHeadline,
            style: TextStyle(
              fontSize: headlineSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.15,
            ),
          ),
        ),
        SizedBox(height: compact ? 12 : 16),
        Text(
          t.heroSupport,
          style: TextStyle(
            fontSize: compact
                ? 15
                : width < 700
                    ? 16
                    : 19,
            color: const Color(0xFFB4B4C0),
            height: 1.5,
          ),
        ),
        SizedBox(height: compact ? 18 : 24),
        _HeroActions(onContact: onContact),
        const SizedBox(height: 16),
        Text(
          t.homeValuePropShort,
          style: const TextStyle(fontSize: 14, color: Colors.white60),
        ),
      ],
    );
  }
}

class _Identity extends StatelessWidget {
  const _Identity({required this.avatarSize});

  final double avatarSize;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Row(
      children: [
        Container(
          width: avatarSize,
          height: avatarSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF7B61FF), width: 2),
          ),
          child: ClipOval(
            child: CustomImage(
              imagePath: ImageAssets.profile,
              width: avatarSize,
              height: avatarSize,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Jorge Grullón',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                t.heroRole,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFB9A7FF),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeroActions extends StatelessWidget {
  const _HeroActions({required this.onContact});

  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    const padding = EdgeInsets.symmetric(horizontal: 24, vertical: 16);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    );
    const textStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.bold);

    final primary = ElevatedButton(
      onPressed: onContact,
      style: withFocusRing(
        ElevatedButton.styleFrom(
          backgroundColor: kCtaFill,
          foregroundColor: Colors.white,
          padding: padding,
          shape: shape,
          textStyle: textStyle,
          elevation: 0,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(child: Text(t.homeCtaContact, textAlign: TextAlign.center)),
          const SizedBox(width: 12),
          const Icon(Icons.arrow_forward_rounded, size: 20),
        ],
      ),
    );
    final secondary = OutlinedButton(
      onPressed: () => context.read<PortfolioLogic>().launchWhatsApp(
            t.contactWhatsAppPrefill,
          ),
      style: withFocusRing(
        OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          padding: padding,
          shape: shape,
          textStyle: textStyle,
        ),
        idle: const BorderSide(color: Colors.white38, width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(child: Text(t.contactBtnWhatsapp)),
          const SizedBox(width: 12),
          const FaIcon(FontAwesomeIcons.whatsapp, size: 20),
        ],
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 480) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [primary, const SizedBox(height: 12), secondary],
          );
        }
        return Wrap(
          spacing: 16,
          runSpacing: 12,
          children: [primary, secondary],
        );
      },
    );
  }
}

class _HeroScreenshot extends StatelessWidget {
  const _HeroScreenshot({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return SizedBox(
      width: width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF7B61FF).withValues(alpha: 0.35),
                  blurRadius: 60,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: AppScreenshot(
              imagePath: ImageAssets.homeData,
              semanticLabel: t.heroScreenshotLabel,
              fallbackMessage: t.heroScreenshotFallback,
            ),
          ),
          const SizedBox(height: 12),
          ExcludeSemantics(
            child: Text(
              t.heroScreenshotCaption,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: Colors.white60),
            ),
          ),
        ],
      ),
    );
  }
}

/// Subtle circuit-board watermark pinned behind the whole page (fixed to the
/// viewport, low-opacity and faded at the edges) so it reads as ambient
/// texture across every section rather than a photo in one spot.
class _SiteBackgroundWatermark extends StatelessWidget {
  const _SiteBackgroundWatermark();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Opacity(
        opacity: 0.10,
        child: ShaderMask(
          shaderCallback: (bounds) => const RadialGradient(
            center: Alignment.center,
            radius: 0.9,
            colors: [Colors.white, Colors.transparent],
            stops: [0.4, 1.0],
          ).createShader(bounds),
          blendMode: BlendMode.dstIn,
          child: const CustomImage(
            imagePath: ImageAssets.heroBackground,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
