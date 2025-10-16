abstract class CounterLocalDataSource {
  Future<int> getValue();
  Future<int> increment();
  Future<int> decrement();
  Future<int> reset();
}

class CounterLocalDataSourceImpl implements CounterLocalDataSource {
  int _memory = 0;

  @override
  Future<int> getValue() async => _memory;

  @override
  Future<int> increment() async => ++_memory;

  @override
  Future<int> decrement() async {
    if (_memory > 0) {
      --_memory;
    }
    return _memory;
  }

  @override
  Future<int> reset() async {
    _memory = 0;
    return _memory;
  }
}
