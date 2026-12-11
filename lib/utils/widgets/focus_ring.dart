import 'package:flutter/material.dart';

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
