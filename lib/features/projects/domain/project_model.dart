class ProjectModel {
  final String title;
  final String description;
  final List<String> techStack;
  final String? githubUrl;
  final String? demoUrl;
  final String imageUrl;

  ProjectModel({
    required this.title,
    required this.description,
    required this.techStack,
    this.githubUrl,
    this.demoUrl,
    required this.imageUrl,
  });
}
