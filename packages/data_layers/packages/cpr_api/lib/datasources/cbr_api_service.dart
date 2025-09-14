import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:data_layers/data_layers.dart';
import 'package:xml/xml.dart';
import 'package:windows1251/windows1251.dart';

class CbrApiService {
  static const String _baseUrl = 'https://www.cbr.ru/scripts';

  /// Получение списка всех валют
  Future<List<Map<String, dynamic>>> getCurrencies() async {
    final uri = Uri.parse('$_baseUrl/XML_valFull.asp');

    try {
      final response = await HttpClientWithTimeout.get(uri);

      if (response.statusCode == 200) {
        final document = XmlDocument.parse(windows1251.decode(response.bodyBytes));
        final itemElements = document.findAllElements('Item');

        return itemElements.map<Map<String, dynamic>>(
          (item) {
            final isoCharCode = item.getElement('ISO_Char_Code')?.innerText ?? '';
            final name = item.getElement('Name')?.innerText ?? '';
            final parentCode = item.getElement('ParentCode')?.innerText ?? '';

            return {
              'code': isoCharCode,
              'name': name,
              'cbrId': parentCode,
            };
          },
        ).toList();
      } else {
        throw Exception('Failed to load currencies: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Request timeout: Failed to load currencies within 5 seconds');
    } on SocketException {
      throw Exception('Network error: No internet connection');
    } on XmlException catch (e) {
      throw Exception('Failed to parse XML response: $e');
    }
  }

  /// Получение текущих курсов валют
  Future<Map<String, dynamic>> getExchangeRates({DateTime? date}) async {
    final dateString = date != null
        ? '?date_req=${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}'
        : '';
    final uri = Uri.parse('$_baseUrl/XML_daily.asp$dateString');

    try {
      final response = await HttpClientWithTimeout.get(uri);

      if (response.statusCode == 200) {
        final document = XmlDocument.parse(windows1251.decode(response.bodyBytes));
        final itemElements = document.findAllElements('Valute');

        final rates = itemElements.map(
          (item) {
            final code = item.getElement('CharCode')?.innerText ?? '';
            final rate = item.getElement('Value')?.innerText ?? '';

            final rateWithDot = rate.replaceAll(',', '.');

            return MapEntry(code, double.parse(rateWithDot));
          },
        );

        return {
          for (final item in rates) item.key: item.value,
        };
      } else {
        throw Exception('Failed to load currencies: ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception('Request timeout: Failed to load currencies within 5 seconds');
    } on SocketException {
      throw Exception('Network error: No internet connection');
    } on XmlException catch (e) {
      throw Exception('Failed to parse XML response: $e');
    }
  }
}
