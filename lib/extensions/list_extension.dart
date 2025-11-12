extension ListExtension<T> on List<T> {
  List<T> superJoin(T separator, {bool includeFirstItem = false, bool includeLastItem = false}) => [
        for (final item in this) ...[
          if (item == first && includeFirstItem) separator,
          item,
          if (item != last || includeLastItem) separator,
        ],
      ];
}
