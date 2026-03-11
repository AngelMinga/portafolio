import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/theme/app_colors.dart';
import 'responsive_layout.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: InkWell(
        onTap: () => context.go('/'),
        child: const Text(
          '<AM />',
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ),
      actions: ResponsiveLayout.isMobile(context)
          ? [
              Builder(
                builder: (context) {
                  return IconButton(
                    icon: const Icon(Icons.menu),
                    onPressed: () {
                      Scaffold.of(context).openEndDrawer();
                    },
                  );
                }
              )
            ]
          : _getNavItems(context),
    );
  }

  List<Widget> _getNavItems(BuildContext context) {
    return [
      _NavBarItem(title: 'Home', path: '/', context: context),
      _NavBarItem(title: 'About', path: '/about', context: context),
      _NavBarItem(title: 'Skills', path: '/skills', context: context),
      _NavBarItem(title: 'Projects', path: '/projects', context: context),
      _NavBarItem(title: 'Contact', path: '/contact', context: context),
      const SizedBox(width: 20),
    ];
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _NavBarItem extends StatelessWidget {
  final String title;
  final String path;
  final BuildContext context;

  const _NavBarItem({
    required this.title,
    required this.path,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => context.go(path),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 16,
        ),
      ),
    );
  }
}
