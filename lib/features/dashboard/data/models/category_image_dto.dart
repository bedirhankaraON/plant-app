import 'package:json_annotation/json_annotation.dart';

part 'category_image_dto.g.dart';

@JsonSerializable()
class CategoryImageDTO {
  const CategoryImageDTO({
    required this.id,
    required this.name,
    required this.url,
    required this.createdAt,
    required this.updatedAt,
    this.alternativeText,
    this.caption,
    this.width,
    this.height,
    this.hash,
    this.ext,
    this.mime,
    this.size,
    this.previewUrl,
    this.provider,
  });

  factory CategoryImageDTO.fromJson(Map<String, dynamic> json) => _$CategoryImageDTOFromJson(json);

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

  Map<String, dynamic> toJson() => _$CategoryImageDTOToJson(this);
}
