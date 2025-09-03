import 'package:amman_crypto/app/controllers/coin_controller.dart';
import 'package:get/get.dart';
import '../controllers/theme_controller.dart';

class ThemeBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(ThemeController());
    Get.lazyPut<CoinController>(() => CoinController());
  }
}
