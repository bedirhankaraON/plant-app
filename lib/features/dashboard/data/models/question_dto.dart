import 'package:json_annotation/json_annotation.dart';

part 'question_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class QuestionDTO {
  const QuestionDTO({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUri,
    required this.uri,
    required this.order,
  });

  factory QuestionDTO.fromJson(Map<String, dynamic> json) => _$QuestionDTOFromJson(json);

  final int id;
  final String title;
  final String subtitle;
  final String imageUri;
  final String uri;
  final int order;

  Map<String, dynamic> toJson() => _$QuestionDTOToJson(this);
}
