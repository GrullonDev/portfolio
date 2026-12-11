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
  });

  final String imagePath;
  final String semanticLabel;
  final String fallbackMessage;
  final PhonePlatform platform;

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
        child: PhoneMockup(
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
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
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
    );
  }
}
