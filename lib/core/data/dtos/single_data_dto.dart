class SingleDataDTO<T> {
  const SingleDataDTO({required this.data});

  factory SingleDataDTO.fromJson(
    List<dynamic> json,
    T Function(Object? json) fromJsonT,
  ) {
    return SingleDataDTO<T>(
      data: json.map((item) => fromJsonT(item)).toList(),
    );
  }

  final List<T> data;

  List<dynamic> toJson(Object? Function(T value) toJsonT) {
    return data.map((item) => toJsonT(item)).toList();
  }
}
