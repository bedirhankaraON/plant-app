class Question {
  const Question({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUri,
    required this.uri,
    required this.order,
  });

  final int id;
  final String title;
  final String subtitle;
  final String imageUri;
  final String uri;
  final int order;
}
