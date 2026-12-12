import 'package:flutter/material.dart';

import 'package:portafolio_app/utils/widgets/device_mockups.dart';

/// A real app screenshot inside a phone frame. If the asset cannot be loaded,
/// it shows a localized fallback message instead of a broken image.
class AppScreenshot extends StatefulWidget {
  const AppScreenshot({
    super.key,
    required this.imagePath,
    required this.semanticLabel,
    required this.fallbackMessage,
    this.platform = PhonePlatform.ios,
    this.phoneFrame = true,
    this.aspectRatio,
  });

  final String imagePath;
  final String semanticLabel;
  final String fallbackMessage;
  final PhonePlatform platform;

  /// When false, shows the image at its own aspect ratio in a rounded card
  /// instead of inside a phone frame (for screens cropped to their content).
  final bool phoneFrame;

  /// Width / height of the image when [phoneFrame] is false. Reserves the
  /// image's space before it loads, so the page does not shift.
  final double? aspectRatio;

  @override
  State<AppScreenshot> createState() => _AppScreenshotState();
}

class _AppScreenshotState extends State<AppScreenshot> {
  bool _failed = false;

  void _markFailed() {
    if (_failed) return;
    // errorBuilder runs during build; update semantics on the next frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _failed = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: !_failed,
      label: _failed ? widget.fallbackMessage : widget.semanticLabel,
      child: ExcludeSemantics(
        child: widget.phoneFrame ? _framed() : _plain(),
      ),
    );
  }

  Widget _plain() {
    final image = Image.asset(
      widget.imagePath,
      width: double.infinity,
      fit: BoxFit.fitWidth,
      errorBuilder: (context, error, stackTrace) {
        _markFailed();
        final fallback = ScreenshotFallback(message: widget.fallbackMessage);
        return widget.aspectRatio == null
            ? SizedBox(height: 200, child: fallback)
            : fallback;
      },
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: widget.aspectRatio == null
            ? image
            : AspectRatio(aspectRatio: widget.aspectRatio!, child: image),
      ),
    );
  }

  Widget _framed() {
    return PhoneMockup(
      platform: widget.platform,
      // Fill the frame so it keeps the phone's proportions even when
      // the screenshot is slightly shorter.
      child: SizedBox.expand(
        child: Image.asset(
          widget.imagePath,
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
          errorBuilder: (context, error, stackTrace) {
            _markFailed();
            return ScreenshotFallback(message: widget.fallbackMessage);
          },
        ),
      ),
    );
  }
}

class ScreenshotFallback extends StatelessWidget {
  const ScreenshotFallback({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2A2152), Color(0xFF151921)],
        ),
      ),
      // The message wraps at the frame's width and only scales down when it
      // is too tall (gallery thumbnails, large text) instead of overflowing.
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: LayoutBuilder(
          builder: (context, constraints) => FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(
              width: constraints.maxWidth,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.phone_iphone_rounded,
                    color: Color(0xFFB9A7FF),
                    size: 32,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
