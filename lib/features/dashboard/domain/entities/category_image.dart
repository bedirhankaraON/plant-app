class CategoryImage {
  const CategoryImage({
    required this.id,
    required this.name,
    required this.url,
    required this.createdAt,
    required this.updatedAt,
    this.alternativeText,
    this.provider,
    this.previewUrl,
    this.caption,
    this.width,
    this.height,
    this.hash,
    this.ext,
    this.mime,
    this.size,
  });

  final int id;
  final String name;
  final String? alternativeText;
  final String? caption;
  final int? width;
  final int? height;
  final String? hash;
  final String? ext;
  final String? mime;
  final double? size;
  final String url;
  final String? previewUrl;
  final String? provider;
  final DateTime createdAt;
  final DateTime updatedAt;
}
