import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/coin_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const CryptoDashboardApp());
}

class CryptoDashboardApp extends StatelessWidget {
  const CryptoDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CoinProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Crypto Dashboard',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
        home: const HomeScreen(),
      ),
    );
  }
}
