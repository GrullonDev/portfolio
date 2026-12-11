import 'package:flutter/material.dart';

/// Violet fill for buttons with white labels: 5.2:1 contrast with white text
/// (WCAG AA) and 3.7:1 against the page background. The brighter #7B61FF only
/// reaches 4.2:1.
const kCtaFill = Color(0xFF6D4FF0);

/// Adds a high-contrast outline to a button while it has keyboard focus, so
/// focus stays visible on the dark background.
ButtonStyle withFocusRing(ButtonStyle style, {BorderSide? idle}) {
  return style.copyWith(
    side: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.focused)
          ? const BorderSide(color: Colors.white, width: 2.5)
          : idle,
    ),
  );
}
