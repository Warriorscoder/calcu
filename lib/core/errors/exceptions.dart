class CacheException implements Exception {
  final String message;
  const CacheException([this.message = 'Cache failure occurred']);

  @override
  String toString() => 'CacheException: $message';
}

class ServerException implements Exception {
  final String message;
  const ServerException([this.message = 'Server failure occurred']);

  @override
  String toString() => 'ServerException: $message';
}
