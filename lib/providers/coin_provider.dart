import 'package:flutter/material.dart';

import '../models/coin.dart';
import '../repositories/coin_repository.dart';

class CoinProvider extends ChangeNotifier {
  final CoinRepository _repository = CoinRepository();

  List<Coin> _coins = [];
  List<Coin> _filteredCoins = [];

  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';

  List<Coin> get coins => _coins;
  List<Coin> get filteredCoins => _filteredCoins;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchCoins() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _coins = await _repository.getCoins();
      _filteredCoins = _coins;
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  void searchCoins(String query) {
    _searchQuery = query;

    if (_searchQuery.isEmpty) {
      _filteredCoins = _coins;
    } else {
      _filteredCoins = _coins.where((coin) {
        return coin.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            coin.symbol.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    notifyListeners();
  }
}
