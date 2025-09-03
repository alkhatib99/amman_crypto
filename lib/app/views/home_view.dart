import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../controllers/coin_controller.dart';
import '../controllers/theme_controller.dart';
import '../../utils/formatters.dart';
import '../routes/app_routes.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final CoinController coinCtrl = Get.find();
    final ThemeController themeCtrl = Get.find();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Amman Crypto"),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Get.toNamed(AppRoutes.search),
          ),
          IconButton(
            icon: Icon(themeCtrl.themeMode.value == ThemeMode.dark
                ? Icons.wb_sunny_outlined
                : Icons.nightlight_round),
            onPressed: themeCtrl.toggleTheme,
          ),
        ],
      ),
      body: Obx(() {
        return ListView.builder(
          itemCount: coinCtrl.filteredCoins.length,
          itemBuilder: (context, index) {
            final coin = coinCtrl.filteredCoins[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: CachedNetworkImageProvider(coin.iconUrl),
              ),
              title: Text(
                coin.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(coin.symbol.toUpperCase()),
              trailing: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    Formatters.formatPrice(coin.price),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    Formatters.formatChange(coin.change24h),
                    style: TextStyle(
                      color: Formatters.getChangeColor(coin.change24h),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              onTap: () {
                Get.toNamed(AppRoutes.detail, arguments: coin);
              },
            );
          },
        );
      }),
    );
  }
}