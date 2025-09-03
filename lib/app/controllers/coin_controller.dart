import 'package:get/get.dart';
import '../../data/models/coin_model.dart';

class CoinController extends GetxController {
  final RxList<CoinModel> allCoins = <CoinModel>[].obs;
  final RxList<CoinModel> filteredCoins = <CoinModel>[].obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    allCoins.value = CoinModel.getMockCoins();
    filteredCoins.value = allCoins;
    ever(searchQuery, (_) => _filterCoins());
  }

  void _filterCoins() {
    if (searchQuery.value.isEmpty) {
      filteredCoins.value = allCoins;
    } else {
      filteredCoins.value = allCoins.where((coin) {
        return coin.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
               coin.symbol.toLowerCase().contains(searchQuery.value.toLowerCase());
      }).toList();
    }
  }
}