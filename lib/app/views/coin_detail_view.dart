import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../utils/formatters.dart';
import '../../data/models/coin_model.dart';

class CoinDetailView extends StatelessWidget {
  const CoinDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final CoinModel coin = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        title: Text(coin.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: CachedNetworkImageProvider(coin.iconUrl),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      coin.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      coin.symbol.toUpperCase(),
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            ListTile(
              title: const Text("Current Price"),
              subtitle: Text(Formatters.formatPrice(coin.price)),
            ),
            const Divider(),
            ListTile(
              title: const Text("24h Change"),
              subtitle: Text(
                Formatters.formatChange(coin.change24h),
                style: TextStyle(
                  color: Formatters.getChangeColor(coin.change24h),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Divider(),
            const Text(
              "Market Info",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _infoRow("Market Cap", "\$1.2T"),
            _infoRow("Volume (24h)", "\$34.5B"),
            _infoRow("Circulating Supply", "19.5M BTC"),
            _infoRow("All Time High", "\$69,000"),
            _infoRow("All Time Low", "\$67.81"),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}