import 'package:crypto_dashboard/screens/coin_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/coin_provider.dart';
import '../widgets/coin_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<CoinProvider>().fetchCoins();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _refresh(CoinProvider provider) async {
    _searchController.clear();
    await provider.fetchCoins();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CoinProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Crypto Dashboard"), centerTitle: true),

      body: Builder(
        builder: (context) {
          if (provider.isLoading) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text("Fetching latest crypto prices..."),
                ],
              ),
            );
          }

          if (provider.error != null) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red),
                    SizedBox(height: 16),
                    Text(provider.error!, textAlign: TextAlign.center),
                    SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: () => provider.fetchCoins(),
                      icon: Icon(Icons.refresh),
                      label: Text("Retry"),
                    ),
                  ],
                ),
              ),
            );
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _searchController,
                  builder: (context, value, child) {
                    return TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: "Search cryptocurrencies...",
                        prefixIcon: const Icon(Icons.search),

                        suffixIcon: value.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  _searchController.clear();
                                  provider.searchCoins('');
                                },
                              )
                            : null,

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onChanged: provider.searchCoins,
                    );
                  },
                ),
              ),

              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => _refresh(provider),
                  child: provider.filteredCoins.isEmpty
                      ? const Center(
                          child: Text(
                            "No cryptocurrencies found.",
                            style: TextStyle(fontSize: 16),
                          ),
                        )
                      : ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          itemCount: provider.filteredCoins.length,
                          itemBuilder: (context, index) {
                            final coin = provider.filteredCoins[index];

                            return InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        CoinDetailsScreen(coin: coin),
                                  ),
                                );
                              },
                              child: CoinCard(coin: coin),
                            );
                          },
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
