// API hatası: kullanıcıya gösterilecek Türkçe mesajı tutar.
class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}
