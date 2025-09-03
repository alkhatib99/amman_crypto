import 'package:amman_crypto/app/bindings/coin_binding.dart';
import 'package:get/get.dart';
import '../views/home_view.dart';
import '../views/coin_detail_view.dart';
import '../views/search_view.dart';

class AppRoutes {
  static const home = '/';
  static const search = '/search';
  static const detail = '/detail';

  static final routes = [
    GetPage(
      name: home,
      page: () => const HomeView(),
      binding: CoinBinding(),
    ),
    GetPage(
      name: search,
      page: () => const SearchView(),
    ),
    GetPage(
      name: detail,
      page: () => const CoinDetailView(),
    ),
  ];
}