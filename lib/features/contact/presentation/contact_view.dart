import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/responsive_layout.dart';

class ContactView extends StatelessWidget {
  const ContactView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 60,
        ),
        child: ResponsiveLayout(
          mobile: _buildContent(context, isMobile: true),
          tablet: _buildContent(context),
          desktop: _buildContent(context),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, {bool isMobile = false}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 150),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 60),
          Text(
            '04. What\'s Next?',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(color: AppColors.primary, fontFamily: 'monospace'),
          ),
          const SizedBox(height: 20),
          Text(
            'Get In Touch',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: 600,
            child: Text(
              "Although I'm not currently looking for any new opportunities, my inbox is always open. "
              "Whether you have a question or just want to say hi, I'll try my best to get back to you!",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
            ),
          ),
          const SizedBox(height: 50),
          ElevatedButton(
            onPressed: () => _launchUrl(AppConstants.email),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.primary),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 25),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            child: const Text('Say Hello', style: TextStyle(fontSize: 16)),
          ),
          const SizedBox(height: 150),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const FaIcon(FontAwesomeIcons.github),
                color: AppColors.textSecondary,
                iconSize: 25,
                onPressed: () => _launchUrl(AppConstants.githubUrl),
              ),
              const SizedBox(width: 20),
              IconButton(
                icon: const FaIcon(FontAwesomeIcons.linkedinIn),
                color: AppColors.textSecondary,
                iconSize: 25,
                onPressed: () => _launchUrl(AppConstants.linkedinUrl),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Text(
              'Built with Flutter Web by ${AppConstants.myName}',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.textSecondary, fontFamily: 'monospace'),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      debugPrint('Could not launch $url');
    }
  }
}
