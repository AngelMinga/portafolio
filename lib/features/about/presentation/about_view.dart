import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/responsive_layout.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 60,
        ),
        child: ResponsiveLayout(
          mobile: _buildMobile(context),
          tablet: _buildTablet(context),
          desktop: _buildDesktop(context),
        ),
      ),
    );
  }

  Widget _buildDesktop(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 150),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 3, child: _buildTextContent(context)),
          const SizedBox(width: 80),
          Expanded(flex: 2, child: _buildGraphicContent(context)),
        ],
      ),
    );
  }

  Widget _buildTablet(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 50),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildGraphicContent(context),
          const SizedBox(height: 60),
          _buildTextContent(context),
        ],
      ),
    );
  }

  Widget _buildMobile(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildGraphicContent(context),
        const SizedBox(height: 40),
        _buildTextContent(context),
      ],
    );
  }

  Widget _buildTextContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '01. ',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(color: AppColors.primary, fontFamily: 'monospace'),
            ),
            Text(
              'About Me',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Container(
                height: 1,
                color: AppColors.surface,
              ),
            ),
          ],
        ),
        const SizedBox(height: 40),
        Text(
          "Hello! My name is Angel and I enjoy creating things that live on the internet and mobile devices. "
          "My interest in mobile development started back in the early days of smartphones, and "
          "has since evolved into a specialization in cross-platform development with Flutter.\n\n"
          "I have over 6 years of experience building scalable applications. "
          "My main focus nowadays is on building robust and well-architected mobile apps using Clean Architecture, Riverpod/BLoC, "
          "and ensuring the highest performance and UX standards.\n\n"
          "My Philosophy:\n"
          "${AppConstants.myPhilosophy}",
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
                height: 1.6,
                fontSize: 16,
              ),
        ),
        const SizedBox(height: 30),
        Text(
          "Here are a few technologies I've been working with recently:",
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildTechList(context, ['Flutter', 'Dart', 'Riverpod/Bloc']),
            const SizedBox(width: 60),
            _buildTechList(context, ['Clean Architecture', 'Firebase', 'Figma']),
          ],
        ),
      ],
    );
  }

  Widget _buildTechList(BuildContext context, List<String> techs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: techs
          .map(
            (t) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  const Icon(Icons.arrow_right, color: AppColors.primary, size: 20),
                  const SizedBox(width: 10),
                  Text(
                    t,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: AppColors.textSecondary, fontFamily: 'monospace'),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildGraphicContent(BuildContext context) {
    return Center(
      child: SizedBox(
        width: ResponsiveLayout.isMobile(context) ? 250 : 300,
        height: ResponsiveLayout.isMobile(context) ? 250 : 300,
        child: Stack(
          children: [
            Positioned(
              top: 15,
              left: 15,
              child: Container(
                width: ResponsiveLayout.isMobile(context) ? 230 : 280,
                height: ResponsiveLayout.isMobile(context) ? 230 : 280,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primary, width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                width: ResponsiveLayout.isMobile(context) ? 230 : 280,
                height: ResponsiveLayout.isMobile(context) ? 230 : 280,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(10),
                  image: const DecorationImage(
                    image: NetworkImage('https://images.unsplash.com/photo-1555066931-4365d14bab8c?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80'),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(AppColors.primary, BlendMode.screen),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
