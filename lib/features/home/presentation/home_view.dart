import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/responsive_layout.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ResponsiveLayout(
        mobile: _buildMobile(context),
        tablet: _buildTablet(context),
        desktop: _buildDesktop(context),
      ),
    );
  }

  Widget _buildDesktop(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 80),
      height: MediaQuery.of(context).size.height - kToolbarHeight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: _buildTextContent(context)),
          Expanded(child: _buildAnimationContent(500)),
        ],
      ),
    );
  }

  Widget _buildTablet(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 60),
      height: MediaQuery.of(context).size.height - kToolbarHeight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: _buildTextContent(context)),
          Expanded(child: _buildAnimationContent(350)),
        ],
      ),
    );
  }

  Widget _buildMobile(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAnimationContent(300),
          const SizedBox(height: 40),
          _buildTextContent(context),
        ],
      ),
    );
  }

  Widget _buildTextContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Hi, I'm",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.primary,
                letterSpacing: 1.2,
              ),
        ),
        const SizedBox(height: 10),
        Text(
          AppConstants.myName,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: ResponsiveLayout.isMobile(context) ? 45 : 60,
                color: AppColors.textPrimary,
              ),
        ),
        const SizedBox(height: 10),
        Text(
          AppConstants.myRole,
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontSize: ResponsiveLayout.isMobile(context) ? 30 : 40,
                color: AppColors.textSecondary,
              ),
        ),
        const SizedBox(height: 20),
        Text(
          AppConstants.myTagIntro,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.textSecondary,
                height: 1.5,
              ),
        ),
        const SizedBox(height: 40),
        ElevatedButton(
          onPressed: () {
            context.go('/projects');
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.black,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text('Check out my work', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ),
      ],
    );
  }

  Widget _buildAnimationContent(double size) {
    return Center(
      child: Lottie.network(
        'https://lottie.host/8cd7b6d1-42cb-46bd-89bb-bde6af71e8bf/oW2TtzrT7C.json',
        width: size,
        height: size,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Icon(Icons.code, size: size * 0.5, color: AppColors.primary);
        },
      ),
    );
  }
}
