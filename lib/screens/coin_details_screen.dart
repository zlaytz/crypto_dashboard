import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/coin.dart';

class CoinDetailsScreen extends StatelessWidget {
  final Coin coin;

  const CoinDetailsScreen({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(locale: 'en_US', symbol: '\$');

    final isPositive = coin.priceChangePercentage24h >= 0;

    return Scaffold(
      appBar: AppBar(title: Text(coin.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.network(coin.image, width: 90),

            const SizedBox(height: 16),

            Text(
              coin.name,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            Text(
              coin.symbol.toUpperCase(),
              style: TextStyle(color: Colors.grey[600], fontSize: 18),
            ),

            const SizedBox(height: 24),

            Text(
              currency.format(coin.currentPrice),
              style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Chip(
              avatar: Icon(
                isPositive ? Icons.trending_up : Icons.trending_down,
                color: Colors.white,
              ),
              backgroundColor: isPositive ? Colors.green : Colors.red,
              label: Text(
                "${coin.priceChangePercentage24h.toStringAsFixed(2)}%",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 30),

            _buildInfoTile("🏆 Market Rank", "#${coin.marketCapRank}"),

            _buildInfoTile("💰 Market Cap", currency.format(coin.marketCap)),

            _buildInfoTile(
              "📊 Total Volume",
              currency.format(coin.totalVolume),
            ),

            _buildInfoTile("⬆ 24H High", currency.format(coin.high24h)),

            _buildInfoTile("⬇ 24H Low", currency.format(coin.low24h)),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(String title, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: ListTile(
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
