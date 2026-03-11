import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'nav_bar.dart';
import 'responsive_layout.dart';
import '../core/theme/app_colors.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NavBar(),
      endDrawer: ResponsiveLayout.isMobile(context) ? _buildDrawer(context) : null,
      body: child,
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surface,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: AppColors.background),
            child: Text(
              '<Angel Minga />',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          _drawerItem(context, 'Home', '/'),
          _drawerItem(context, 'About', '/about'),
          _drawerItem(context, 'Skills', '/skills'),
          _drawerItem(context, 'Projects', '/projects'),
          _drawerItem(context, 'Contact', '/contact'),
        ],
      ),
    );
  }

  Widget _drawerItem(BuildContext context, String title, String path) {
    return ListTile(
      title: Text(title, style: const TextStyle(color: AppColors.textPrimary)),
      onTap: () {
        context.pop(); // close drawer
        context.go(path);
      },
    );
  }
}
