import 'package:http/http.dart' as http;

/// HTTP клиент с настройками таймаута
class HttpClientWithTimeout {
  static const Duration _timeout = Duration(seconds: 30);

  /// Выполняет GET запрос с таймаутом
  static Future<http.Response> get(Uri url, {Map<String, String>? headers}) async {
    return await http.get(url, headers: headers).timeout(_timeout);
  }

  /// Выполняет POST запрос с таймаутом
  static Future<http.Response> post(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
  }) async {
    return await http.post(url, headers: headers, body: body).timeout(_timeout);
  }

  /// Выполняет PUT запрос с таймаутом
  static Future<http.Response> put(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
  }) async {
    return await http.put(url, headers: headers, body: body).timeout(_timeout);
  }

  /// Выполняет DELETE запрос с таймаутом
  static Future<http.Response> delete(Uri url, {Map<String, String>? headers}) async {
    return await http.delete(url, headers: headers).timeout(_timeout);
  }
}
