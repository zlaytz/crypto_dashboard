class Coin {
  final String id;
  final String symbol;
  final String name;
  final String image;

  final double currentPrice;
  final double priceChangePercentage24h;

  final int marketCapRank;
  final double marketCap;
  final double totalVolume;
  final double high24h;
  final double low24h;

  const Coin({
    required this.id,
    required this.symbol,
    required this.name,
    required this.image,
    required this.currentPrice,
    required this.priceChangePercentage24h,
    required this.marketCapRank,
    required this.marketCap,
    required this.totalVolume,
    required this.high24h,
    required this.low24h,
  });

  factory Coin.fromJson(Map<String, dynamic> json) {
    return Coin(
      id: json['id'],
      symbol: json['symbol'],
      name: json['name'],
      image: json['image'],
      currentPrice: (json['current_price'] as num).toDouble(),
      priceChangePercentage24h:
          (json['price_change_percentage_24h'] as num?)?.toDouble() ?? 0,

      marketCapRank: (json['market_cap_rank'] as num?)?.toInt() ?? 0,
      marketCap: (json['market_cap'] as num?)?.toDouble() ?? 0,
      totalVolume: (json['total_volume'] as num?)?.toDouble() ?? 0,
      high24h: (json['high_24h'] as num?)?.toDouble() ?? 0,
      low24h: (json['low_24h'] as num?)?.toDouble() ?? 0,
    );
  }
}
