import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/responsive_layout.dart';
import '../domain/project_model.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ProjectsView extends StatelessWidget {
  const ProjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = _getProjects();

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 60,
        ),
        child: ResponsiveLayout(
          mobile: _buildContent(context, projects, isMobile: true),
          tablet: _buildContent(context, projects, isTablet: true),
          desktop: _buildContent(context, projects),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, List<ProjectModel> projects, {bool isMobile = false, bool isTablet = false}) {
    int crossAxisCount = 3;
    if (isMobile) crossAxisCount = 1;
    if (isTablet) crossAxisCount = 2;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '03. ',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(color: AppColors.primary, fontFamily: 'monospace'),
              ),
              Text(
                'Some Things I\'ve Built',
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
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: projects.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              childAspectRatio: 0.8,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
            ),
            itemBuilder: (context, index) {
              return _ProjectCard(project: projects[index]);
            },
          ),
        ],
      ),
    );
  }

  List<ProjectModel> _getProjects() {
    return [
      ProjectModel(
        title: 'E-Commerce Mobile App',
        description: 'A fully functional high-performance e-commerce application built with Flutter and Firebase. Includes payment gateway integration, real-time cart, and user authentication.',
        techStack: ['Flutter', 'Riverpod', 'Firebase', 'Stripe'],
        githubUrl: 'https://github.com',
        imageUrl: 'https://images.unsplash.com/photo-1523206489230-c012c64b2b48?auto=format&fit=crop&q=80',
      ),
      ProjectModel(
        title: 'Task Management System',
        description: 'A scalable task management solution with modular architecture. Deep focus on clean code, domain-driven design, and maintainability across platforms.',
        techStack: ['Flutter', 'Clean Architecture', 'BLoC', 'REST API'],
        githubUrl: 'https://github.com',
        demoUrl: 'https://example.com',
        imageUrl: 'https://images.unsplash.com/photo-1611162617474-5b21e879e113?auto=format&fit=crop&q=80',
      ),
      ProjectModel(
        title: 'FinTech Dashboard',
        description: 'Complex financial charts and dashboard data integration displaying real-time analytics, portfolio performance, and market trends for users.',
        techStack: ['Flutter Web', 'WebSockets', 'Provider', 'Charts'],
        demoUrl: 'https://example.com',
        imageUrl: 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&q=80',
      ),
    ];
  }
}

class _ProjectCard extends StatefulWidget {
  final ProjectModel project;

  const _ProjectCard({required this.project});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.translationValues(0, isHovered ? -10 : 0, 0),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          boxShadow: isHovered
              ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.2), blurRadius: 20, offset: const Offset(0, 10))]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            Expanded(
              flex: 4,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                    child: Image.network(
                      widget.project.imageUrl,
                      fit: BoxFit.cover,
                      color: isHovered ? null : AppColors.primary.withValues(alpha: 0.5),
                      colorBlendMode: isHovered ? null : BlendMode.srcOver,
                    ),
                  ),
                ],
              ),
            ),
            // Content Section
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Featured Project',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.primary, fontFamily: 'monospace'),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.project.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: isHovered ? AppColors.primary : AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 15),
                    Expanded(
                      child: Text(
                        widget.project.description,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary, height: 1.5),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 5,
                      children: widget.project.techStack
                          .map((t) => Text(
                                t,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary, fontFamily: 'monospace'),
                              ))
                          .toList(),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        if (widget.project.githubUrl != null)
                          IconButton(
                            icon: const FaIcon(FontAwesomeIcons.github, color: AppColors.textPrimary, size: 20),
                            onPressed: () => _launchUrl(widget.project.githubUrl!),
                            tooltip: 'GitHub',
                          ),
                        if (widget.project.demoUrl != null)
                          IconButton(
                            icon: const FaIcon(FontAwesomeIcons.arrowUpRightFromSquare, color: AppColors.textPrimary, size: 20),
                            onPressed: () => _launchUrl(widget.project.demoUrl!),
                            tooltip: 'Live Demo',
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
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
