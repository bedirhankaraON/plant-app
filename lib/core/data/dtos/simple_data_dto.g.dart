// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'simple_data_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SimpleDataDTO<T> _$SimpleDataDTOFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => SimpleDataDTO<T>(
  data: (json['data'] as List<dynamic>).map(fromJsonT).toList(),
  meta: MetaDTO.fromJson(json['meta'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SimpleDataDTOToJson<T>(
  SimpleDataDTO<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'data': instance.data.map(toJsonT).toList(),
  'meta': instance.meta,
};

MetaDTO _$MetaDTOFromJson(Map<String, dynamic> json) => MetaDTO(
  pagination: PaginationDTO.fromJson(
    json['pagination'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$MetaDTOToJson(MetaDTO instance) => <String, dynamic>{
  'pagination': instance.pagination,
};

PaginationDTO _$PaginationDTOFromJson(Map<String, dynamic> json) =>
    PaginationDTO(
      page: (json['page'] as num).toInt(),
      pageSize: (json['pageSize'] as num).toInt(),
      pageCount: (json['pageCount'] as num).toInt(),
      total: (json['total'] as num).toInt(),
    );

Map<String, dynamic> _$PaginationDTOToJson(PaginationDTO instance) =>
    <String, dynamic>{
      'page': instance.page,
      'pageSize': instance.pageSize,
      'pageCount': instance.pageCount,
      'total': instance.total,
    };
