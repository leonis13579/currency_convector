import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:data_layers/data_layers.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class CurrencyApiService {
  static const String _baseUrl = 'https://v6.exchangerate-api.com/v6';

  String? get _apiKey => dotenv.env['EXCHANGE_RATE_API_KEY'];

  Future<Map<String, dynamic>> getExchangeRates(String baseCurrency) async {
    if (_apiKey == null) throw Exception('Failed to load exchange api key');

    final uri = Uri.parse('$_baseUrl/$_apiKey/latest/$baseCurrency');

    try {
      final response = await HttpClientWithTimeout.get(uri);

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load exchange rates: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Request timeout: Failed to load exchange rates within 5 seconds');
    } on SocketException {
      throw Exception('Network error: No internet connection');
    }
  }

  Future<List<Map<String, dynamic>>> getCurrencies() async {
    if (_apiKey == null) throw Exception('Failed to load exchange api key');

    try {
      final response = await HttpClientWithTimeout.get(Uri.parse('$_baseUrl/$_apiKey/codes'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final supportedCodes = data['supported_codes'] as List<dynamic>;
        return List<Map<String, dynamic>>.from(supportedCodes.map((code) => {'code': code[0], 'name': code[1]}));
      } else {
        throw Exception('Failed to load currencies: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Request timeout: Failed to load currencies within 5 seconds');
    } on SocketException {
      throw Exception('Network error: No internet connection');
    }
  }

  Future<Map<String, dynamic>> getHistoricalRates(
    String baseCurrency,
    DateTime date,
  ) async {
    final uri = Uri.parse('$_baseUrl/$_apiKey/history/$baseCurrency/${date.year}/${date.month}/${date.day}');

    try {
      final response = await HttpClientWithTimeout.get(uri);

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load historical rates: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Request timeout: Failed to load historical rates within 5 seconds');
    } on SocketException {
      throw Exception('Network error: No internet connection');
    }
  }
}
