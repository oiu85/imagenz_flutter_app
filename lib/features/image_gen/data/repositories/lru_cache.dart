import 'dart:collection';

/// Simple LRU cache with fixed capacity.
class LruCache<K, V> {
  final int _capacity;
  final LinkedHashMap<K, V> _map = LinkedHashMap();

  LruCache(this._capacity);

  V? get(K key) {
    final value = _map.remove(key);
    if (value != null) {
      _map[key] = value;
    }
    return value;
  }

  void put(K key, V value) {
    if (_map.containsKey(key)) {
      _map.remove(key);
    } else if (_map.length >= _capacity) {
      _map.remove(_map.keys.first);
    }
    _map[key] = value;
  }

  void clear() => _map.clear();
}
