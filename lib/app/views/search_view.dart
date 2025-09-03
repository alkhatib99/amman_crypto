import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/coin_controller.dart';
import '../../utils/formatters.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    final CoinController coinCtrl = Get.find();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: "Search coins...",
            border: InputBorder.none,
          ),
          onChanged: (value) {
            coinCtrl.searchQuery.value = value;
          },
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        return ListView.builder(
          itemCount: coinCtrl.filteredCoins.length,
          itemBuilder: (context, index) {
            final coin = coinCtrl.filteredCoins[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(coin.iconUrl),
              ),
              title: Text(coin.name),
              subtitle: Text(Formatters.formatPrice(coin.price)),
              trailing: Text(
                Formatters.formatChange(coin.change24h),
                style: TextStyle(
                  color: Formatters.getChangeColor(coin.change24h),
                ),
              ),
              onTap: () {
                Get.toNamed('/detail', arguments: coin);
              },
            );
          },
        );
      }),
    );
  }
}