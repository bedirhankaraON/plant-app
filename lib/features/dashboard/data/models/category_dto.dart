import 'package:json_annotation/json_annotation.dart';
import 'package:plant_app/features/dashboard/data/models/category_image_dto.dart';

part 'category_dto.g.dart';

@JsonSerializable()
class CategoryDTO {
  const CategoryDTO({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.publishedAt,
    required this.title,
    required this.rank,
    required this.image,
  });

  factory CategoryDTO.fromJson(Map<String, dynamic> json) => _$CategoryDTOFromJson(json);

  final int id;
  final String name;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime publishedAt;
  final String title;
  final int rank;
  final CategoryImageDTO image;

  Map<String, dynamic> toJson() => _$CategoryDTOToJson(this);
}
