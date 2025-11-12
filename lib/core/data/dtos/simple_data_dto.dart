import 'package:json_annotation/json_annotation.dart';

part 'simple_data_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, genericArgumentFactories: true)
class SimpleDataDTO<T> {
  const SimpleDataDTO({
    required this.data,
    required this.meta,
  });

  factory SimpleDataDTO.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$SimpleDataDTOFromJson(json, fromJsonT);

  final List<T> data;
  final MetaDTO meta;

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) => _$SimpleDataDTOToJson(this, toJsonT);
}

@JsonSerializable(fieldRename: FieldRename.snake)
class MetaDTO {
  const MetaDTO({required this.pagination});
  factory MetaDTO.fromJson(Map<String, dynamic> json) => _$MetaDTOFromJson(json);

  final PaginationDTO pagination;

  Map<String, dynamic> toJson() => _$MetaDTOToJson(this);
}

@JsonSerializable()
class PaginationDTO {
  const PaginationDTO({
    required this.page,
    required this.pageSize,
    required this.pageCount,
    required this.total,
  });

  factory PaginationDTO.fromJson(Map<String, dynamic> json) => _$PaginationDTOFromJson(json);

  final int page;
  final int pageSize;
  final int pageCount;
  final int total;

  Map<String, dynamic> toJson() => _$PaginationDTOToJson(this);
}
