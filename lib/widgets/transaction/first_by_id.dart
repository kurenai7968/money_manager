Map<int, T> firstById<T>(List<T> items, int? Function(T item) idOf) {
  final index = <int, T>{};
  for (final item in items) {
    final id = idOf(item);
    if (id != null) {
      index.putIfAbsent(id, () => item);
    }
  }
  return index;
}
