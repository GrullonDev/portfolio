import 'package:flutter/material.dart';

/// Title, accent bar and optional intro shared by the home page sections.
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.intro});

  final String title;
  final String? intro;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 600;

    return Column(
      children: [
        Semantics(
          header: true,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: narrow ? 30 : 42,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            color: const Color(0xFF9D5CFF),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        if (intro != null) ...[
          const SizedBox(height: 20),
          Text(
            intro!,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: narrow ? 16 : 18,
              color: const Color(0xFFB4B4C0),
              height: 1.5,
            ),
          ),
        ],
      ],
    );
  }
}
