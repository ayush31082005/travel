class StorageService {
  static final Map<String, Object?> _memory = {};

  Future<void> write(String key, Object? value) async {
    _memory[key] = value;
  }

  Future<T?> read<T>(String key) async {
    return _memory[key] as T?;
  }

  Future<void> remove(String key) async {
    _memory.remove(key);
  }
}
