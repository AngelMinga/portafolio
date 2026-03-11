import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../widgets/main_layout.dart';
import '../../features/home/presentation/home_view.dart';
import '../../features/about/presentation/about_view.dart';
import '../../features/skills/presentation/skills_view.dart';
import '../../features/projects/presentation/projects_view.dart';
import '../../features/contact/presentation/contact_view.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    navigatorKey: _rootNavigatorKey,
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return MainLayout(child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const HomeView(),
          ),
          GoRoute(
            path: '/about',
            builder: (context, state) => const AboutView(),
          ),
          GoRoute(
            path: '/skills',
            builder: (context, state) => const SkillsView(),
          ),
          GoRoute(
            path: '/projects',
            builder: (context, state) => const ProjectsView(),
          ),
          GoRoute(
            path: '/contact',
            builder: (context, state) => const ContactView(),
          ),
        ],
      ),
    ],
  );
});
