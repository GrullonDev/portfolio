import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';

import 'package:portafolio_app/features/home_page.dart';
import 'package:portafolio_app/features/recruiters/recruiters_section.dart';
import 'package:portafolio_app/features/testimonials/presentation/review_page.dart';

void navigateTo(BuildContext context, String routeName) {
  context.goNamed(routeName);
}

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomePage(),
    ),
    // Shareable link that opens the page at the recruiter summary.
    GoRoute(
      path: kRecruitersPath,
      name: 'recruiters',
      builder: (context, state) =>
          const HomePage(initialSection: HomeSection.recruiters),
    ),
    // Hidden testimonial form: /review?token=<token>
    GoRoute(
      path: '/review',
      name: 'review',
      builder: (context, state) =>
          ReviewPage(token: state.uri.queryParameters['token'] ?? ''),
    ),
  ],
);
