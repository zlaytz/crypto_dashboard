import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/coin.dart';

class ApiService {
  static const String _baseUrl = 'https://api.coingecko.com/api/v3';

  Future<List<Coin>> fetchCoins() async {
    final response = await http.get(
      Uri.parse(
        '$_baseUrl/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=20&page=1&sparkline=false',
      ),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = jsonDecode(response.body);

      return jsonData.map((coin) => Coin.fromJson(coin)).toList();
    }

    throw Exception('Failed to load coins');
  }
}
