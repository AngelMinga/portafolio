import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/responsive_layout.dart';
import '../../../widgets/animated_skill_bar.dart';

class SkillsView extends StatelessWidget {
  const SkillsView({super.key});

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
          tablet: _buildContent(context, isMobile: false),
          desktop: _buildContent(context, isMobile: false),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, {required bool isMobile}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 150),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '02. ',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(color: AppColors.primary, fontFamily: 'monospace'),
              ),
              Text(
                'Skills',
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
          const SizedBox(height: 60),
          isMobile
              ? Column(
                  children: [
                    _buildSkillGroupSeparator(context, 'Mobile Development', _mobileSkills()),
                    const SizedBox(height: 40),
                    _buildSkillGroupSeparator(context, 'Architecture & Patterns', _archSkills()),
                    const SizedBox(height: 40),
                    _buildSkillGroupSeparator(context, 'State Management', _stateSkills()),
                    const SizedBox(height: 40),
                    _buildSkillGroupSeparator(context, 'Tools & CI/CD', _toolsSkills()),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          _buildSkillGroupSeparator(context, 'Mobile Development', _mobileSkills()),
                          const SizedBox(height: 40),
                          _buildSkillGroupSeparator(context, 'State Management', _stateSkills()),
                        ],
                      ),
                    ),
                    const SizedBox(width: 60),
                    Expanded(
                      child: Column(
                        children: [
                          _buildSkillGroupSeparator(context, 'Architecture & Patterns', _archSkills()),
                          const SizedBox(height: 40),
                          _buildSkillGroupSeparator(context, 'Tools & CI/CD', _toolsSkills()),
                        ],
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildSkillGroupSeparator(BuildContext context, String title, List<Widget> skills) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.secondary,
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 20),
        ...skills,
      ],
    );
  }

  List<Widget> _mobileSkills() => [
        const AnimatedSkillBar(skillName: 'Flutter', percentage: 0.95),
        const AnimatedSkillBar(skillName: 'Dart', percentage: 0.90),
        const AnimatedSkillBar(skillName: 'Android (Kotlin/Java)', percentage: 0.75),
      ];

  List<Widget> _archSkills() => [
        const AnimatedSkillBar(skillName: 'Clean Architecture', percentage: 0.90),
        const AnimatedSkillBar(skillName: 'SOLID Principles', percentage: 0.85),
        const AnimatedSkillBar(skillName: 'Design Patterns', percentage: 0.80),
      ];

  List<Widget> _stateSkills() => [
        const AnimatedSkillBar(skillName: 'BLoC', percentage: 0.90),
        const AnimatedSkillBar(skillName: 'Riverpod', percentage: 0.85),
        const AnimatedSkillBar(skillName: 'Provider', percentage: 0.95),
      ];

  List<Widget> _toolsSkills() => [
        const AnimatedSkillBar(skillName: 'Git / GitHub', percentage: 0.90),
        const AnimatedSkillBar(skillName: 'Firebase', percentage: 0.85),
        const AnimatedSkillBar(skillName: 'Figma', percentage: 0.70),
        const AnimatedSkillBar(skillName: 'CI/CD (Codemagic/Actions)', percentage: 0.80),
      ];
}
