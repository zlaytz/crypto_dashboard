import '../models/coin.dart';
import '../services/api_service.dart';

class CoinRepository {
  final ApiService _apiService;

  CoinRepository({ApiService? apiService})
    : _apiService = apiService ?? ApiService();

  Future<List<Coin>> getCoins() async {
    return await _apiService.fetchCoins();
  }
}
