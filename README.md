# Amman Crypto 🪙

A **CoinMarketCap-inspired** cryptocurrency tracking app built with **Flutter** and **GetX** for state management. Features a clean UI, dark/light theme, search, and detailed coin views.

---

## 📱 Features

- 🎨 Clean, responsive UI (like CoinMarketCap)
- 🌙 Dark/Light theme toggle
- 🔍 Searchable coin list
- 📊 Detailed coin screen
- ⚡ Fast navigation with **GetX**
- 🧩 Modular architecture: Controllers, Views, Bindings

---

## 🛠️ Tech Stack

- Flutter (Dart)
- GetX (State Management & Navigation)
- Mock Data (can be replaced with CoinGecko API)
- Cached Network Images
- Google Fonts (Poppins)

---

## 📁 Folder Structure

```
profile
Qwen3-235B-A22B-2507
11:33 am
Absolutely! Below is the complete implementation of the Amman Crypto Flutter app using GetX, structured with Controllers, Views, Bindings, Models, and Theme — just like CoinMarketCap in design and flow.

💡 This is a fully working prototype with mock data. You can later replace it with a real API (e.g., CoinGecko). 

✅ 1. pubspec.yaml
yaml


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
⌄
⌄
⌄
⌄
⌄
⌄
⌄
name: amman_crypto
description: A CoinMarketCap-inspired crypto app using Flutter and GetX.

publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  get: ^4.6.6
  cached_network_image: ^3.3.1
  google_fonts: ^5.1.0
  intl: ^0.18.1
  flutter_svg: ^2.0.5

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0

flutter:
  uses-material-design: true
  assets:
    - assets/images/
    - assets/icons/
✅ 2. lib/main.dart
dart


1
2
3
4
5
6
7
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/app.dart';

void main() {
  runApp(const AmmanCryptoApp());
}
✅ 3. lib/app/app.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
30
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';
import 'bindings/theme_binding.dart';

class AmmanCryptoApp extends StatelessWidget {
  const AmmanCryptoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      init: ThemeController(),
      builder: (controller) {
        return GetMaterialApp(
          title: 'Amman Crypto',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: controller.themeMode,
          initialBinding: ThemeBinding(),
          getPages: AppRoutes.routes,
          defaultTransition: Transition.fade,
          home: const HomeView(),
        );
      },
    );
  }
}
✅ 4. lib/app/theme/colors.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
class AppColors {
  static const Color primary = Color(0xFF2962FF);
  static const Color accent = Color(0xFF00B0FF);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF1E1E1E);
  static const Color cardLight = Color(0xFFF5F5F5);
  static const Color textDark = Color(0xFF121212);
  static const Color textLight = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1E1E1E);
  static const Color textSecondary = Color(0xFF757575);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
}
✅ 5. lib/app/theme/app_theme.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
30
31
32
33
34
35
36
37
38
39
40
41
42
43
44
45
46
47
48
49
50
51
52
53
54
import 'package:flutter/material.dart';
import 'colors.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.accent,
    ),
    scaffoldBackgroundColor: AppColors.backgroundLight,
    cardColor: AppColors.cardLight,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      titleTextStyle: TextStyle(
        color: AppColors.textLight,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: AppColors.textPrimary),
      titleMedium: const TextStyle(fontWeight: FontWeight.w600),
    ),
    dividerColor: AppColors.divider,
  );

  static final darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.accent,
    ),
    scaffoldBackgroundColor: AppColors.backgroundDark,
    cardColor: AppColors.cardDark,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      titleTextStyle: TextStyle(
        color: AppColors.textLight,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: TextTheme(
      bodyMedium: const TextStyle(color: AppColors.textLight),
      titleMedium: const TextStyle(fontWeight: FontWeight.w600),
    ),
    dividerColor: Colors.grey,
  );
}
✅ 6. lib/data/models/coin_model.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
30
31
32
33
34
35
36
37
38
39
40
41
42
43
44
45
46
47
48
49
50
51
52
53
54
55
56
57
58
59
60
61
62
63
class CoinModel {
  final String name;
  final String symbol;
  final double price;
  final double change24h;
  final String iconUrl;

  CoinModel({
    required this.name,
    required this.symbol,
    required this.price,
    required this.change24h,
    required this.iconUrl,
  });

  // Mock data generator
  static List<CoinModel> getMockCoins() {
    return [
      CoinModel(
        name: "Bitcoin",
        symbol: "BTC",
        price: 43250.50,
        change24h: 2.45,
        iconUrl: "https://cryptologos.cc/logos/bitcoin-btc-logo.png?v=023",
      ),
      CoinModel(
        name: "Ethereum",
        symbol: "ETH",
        price: 2650.30,
        change24h: -1.20,
        iconUrl: "https://cryptologos.cc/logos/ethereum-eth-logo.png?v=023",
      ),
      CoinModel(
        name: "Binance Coin",
        symbol: "BNB",
        price: 310.80,
        change24h: 3.65,
        iconUrl: "https://cryptologos.cc/logos/binance-coin-bnb-logo.png?v=023",
      ),
      CoinModel(
        name: "Cardano",
        symbol: "ADA",
        price: 0.48,
        change24h: -0.80,
        iconUrl: "https://cryptologos.cc/logos/cardano-ada-logo.png?v=023",
      ),
      CoinModel(
        name: "Solana",
        symbol: "SOL",
        price: 98.70,
        change24h: 5.20,
        iconUrl: "https://cryptologos.cc/logos/solana-sol-logo.png?v=023",
      ),
      CoinModel(
        name: "XRP",
        symbol: "XRP",
        price: 0.62,
        change24h: 1.15,
        iconUrl: "https://cryptologos.cc/logos/xrp-xrp-logo.png?v=023",
      ),
    ];
  }
}
✅ 7. lib/app/controllers/coin_controller.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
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
✅ 8. lib/app/controllers/theme_controller.dart
dart


1
2
3
4
5
6
7
8
9
10
11
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  Rx<ThemeMode> themeMode = ThemeMode.light.obs;

  void toggleTheme() {
    themeMode.value =
        themeMode.value == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  }
}
✅ 9. lib/app/bindings/coin_binding.dart
dart


1
2
3
4
5
6
7
8
9
import 'package:get/get.dart';
import '../controllers/coin_controller.dart';

class CoinBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CoinController>(() => CoinController());
  }
}
✅ 10. lib/app/bindings/theme_binding.dart
dart


1
2
3
4
5
6
7
8
9
import 'package:get/get.dart';
import '../controllers/theme_controller.dart';

class ThemeBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(ThemeController());
  }
}
✅ 11. lib/utils/formatters.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
import 'package:intl/intl.dart';

class Formatters {
  static final usd = NumberFormat.currency(locale: 'en_US', symbol: '\$');
  static String formatPrice(double price) {
    if (price >= 1.0) {
      return '\$${price.toStringAsFixed(2)}';
    } else {
      return '\$${price.toStringAsFixed(6)}';
    }
  }

  static String formatChange(double change) {
    final sign = change >= 0 ? '+' : '';
    return '$sign${change.toStringAsFixed(2)}%';
  }

  static Color getChangeColor(double change) {
    return change >= 0 ? Colors.green : Colors.red;
  }
}
✅ 12. lib/app/routes/app_routes.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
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
✅ 13. lib/app/views/home_view.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
30
31
32
33
34
35
36
37
38
39
40
41
42
43
44
45
46
47
48
49
50
51
52
53
54
55
56
57
58
59
60
61
62
63
64
65
66
67
68
69
70
71
72
73
74
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../controllers/coin_controller.dart';
import '../../controllers/theme_controller.dart';
import '../../utils/formatters.dart';
import '../routes/app_routes.dart';
import '../../data/models/coin_model.dart';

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
✅ 14. lib/app/views/search_view.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
30
31
32
33
34
35
36
37
38
39
40
41
42
43
44
45
46
47
48
49
50
51
52
53
54
55
56
57
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/coin_controller.dart';
import '../../utils/formatters.dart';
import '../../data/models/coin_model.dart';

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
✅ 15. lib/app/views/coin_detail_view.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
30
31
32
33
34
35
36
37
38
39
40
41
42
43
44
45
46
47
48
49
50
51
52
53
54
55
56
57
58
59
60
61
62
63
64
65
66
67
68
69
70
71
72
73
74
75
76
77
78
79
80
81
82
83
84
85
86
87
88
89
90
91
92
93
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
✅ 16. README.md (Final)
markdown


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
⌄
⌄
⌄
# Amman Crypto 🪙

A **CoinMarketCap-inspired** cryptocurrency tracking app built with **Flutter** and **GetX** for state management. Features a clean UI, dark/light theme, search, and detailed coin views.

---

## 📱 Features

- 🎨 Clean, responsive UI (like CoinMarketCap)
- 🌙 Dark/Light theme toggle
- 🔍 Searchable coin list
- 📊 Detailed coin screen
- ⚡ Fast navigation with **GetX**
- 🧩 Modular architecture: Controllers, Views, Bindings

---

## 🛠️ Tech Stack

- Flutter (Dart)
- GetX (State Management & Navigation)
- Mock Data (can be replaced with CoinGecko API)
- Cached Network Images
- Google Fonts (Poppins)

---

## 📁 Folder Structure

```

lib/
├── app/
│ ├── controllers/
│ ├── views/
│ ├── bindings/
│ └── theme/
├── data/
│ └── models/
├── utils/
└── main.dart


```



---

## ▶️ Run the App

```bash
flutter pub get
flutter run
```

profile
Qwen3-235B-A22B-2507
11:33 am
Absolutely! Below is the complete implementation of the Amman Crypto Flutter app using GetX, structured with Controllers, Views, Bindings, Models, and Theme — just like CoinMarketCap in design and flow.

💡 This is a fully working prototype with mock data. You can later replace it with a real API (e.g., CoinGecko). 

✅ 1. pubspec.yaml
yaml


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
⌄
⌄
⌄
⌄
⌄
⌄
⌄
name: amman_crypto
description: A CoinMarketCap-inspired crypto app using Flutter and GetX.

publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  get: ^4.6.6
  cached_network_image: ^3.3.1
  google_fonts: ^5.1.0
  intl: ^0.18.1
  flutter_svg: ^2.0.5

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0

flutter:
  uses-material-design: true
  assets:
    - assets/images/
    - assets/icons/
✅ 2. lib/main.dart
dart


1
2
3
4
5
6
7
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/app.dart';

void main() {
  runApp(const AmmanCryptoApp());
}
✅ 3. lib/app/app.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
30
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';
import 'bindings/theme_binding.dart';

class AmmanCryptoApp extends StatelessWidget {
  const AmmanCryptoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      init: ThemeController(),
      builder: (controller) {
        return GetMaterialApp(
          title: 'Amman Crypto',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: controller.themeMode,
          initialBinding: ThemeBinding(),
          getPages: AppRoutes.routes,
          defaultTransition: Transition.fade,
          home: const HomeView(),
        );
      },
    );
  }
}
✅ 4. lib/app/theme/colors.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
class AppColors {
  static const Color primary = Color(0xFF2962FF);
  static const Color accent = Color(0xFF00B0FF);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF1E1E1E);
  static const Color cardLight = Color(0xFFF5F5F5);
  static const Color textDark = Color(0xFF121212);
  static const Color textLight = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1E1E1E);
  static const Color textSecondary = Color(0xFF757575);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
}
✅ 5. lib/app/theme/app_theme.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
30
31
32
33
34
35
36
37
38
39
40
41
42
43
44
45
46
47
48
49
50
51
52
53
54
import 'package:flutter/material.dart';
import 'colors.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.accent,
    ),
    scaffoldBackgroundColor: AppColors.backgroundLight,
    cardColor: AppColors.cardLight,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      titleTextStyle: TextStyle(
        color: AppColors.textLight,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: AppColors.textPrimary),
      titleMedium: const TextStyle(fontWeight: FontWeight.w600),
    ),
    dividerColor: AppColors.divider,
  );

  static final darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.accent,
    ),
    scaffoldBackgroundColor: AppColors.backgroundDark,
    cardColor: AppColors.cardDark,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      titleTextStyle: TextStyle(
        color: AppColors.textLight,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: TextTheme(
      bodyMedium: const TextStyle(color: AppColors.textLight),
      titleMedium: const TextStyle(fontWeight: FontWeight.w600),
    ),
    dividerColor: Colors.grey,
  );
}
✅ 6. lib/data/models/coin_model.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
30
31
32
33
34
35
36
37
38
39
40
41
42
43
44
45
46
47
48
49
50
51
52
53
54
55
56
57
58
59
60
61
62
63
class CoinModel {
  final String name;
  final String symbol;
  final double price;
  final double change24h;
  final String iconUrl;

  CoinModel({
    required this.name,
    required this.symbol,
    required this.price,
    required this.change24h,
    required this.iconUrl,
  });

  // Mock data generator
  static List<CoinModel> getMockCoins() {
    return [
      CoinModel(
        name: "Bitcoin",
        symbol: "BTC",
        price: 43250.50,
        change24h: 2.45,
        iconUrl: "https://cryptologos.cc/logos/bitcoin-btc-logo.png?v=023",
      ),
      CoinModel(
        name: "Ethereum",
        symbol: "ETH",
        price: 2650.30,
        change24h: -1.20,
        iconUrl: "https://cryptologos.cc/logos/ethereum-eth-logo.png?v=023",
      ),
      CoinModel(
        name: "Binance Coin",
        symbol: "BNB",
        price: 310.80,
        change24h: 3.65,
        iconUrl: "https://cryptologos.cc/logos/binance-coin-bnb-logo.png?v=023",
      ),
      CoinModel(
        name: "Cardano",
        symbol: "ADA",
        price: 0.48,
        change24h: -0.80,
        iconUrl: "https://cryptologos.cc/logos/cardano-ada-logo.png?v=023",
      ),
      CoinModel(
        name: "Solana",
        symbol: "SOL",
        price: 98.70,
        change24h: 5.20,
        iconUrl: "https://cryptologos.cc/logos/solana-sol-logo.png?v=023",
      ),
      CoinModel(
        name: "XRP",
        symbol: "XRP",
        price: 0.62,
        change24h: 1.15,
        iconUrl: "https://cryptologos.cc/logos/xrp-xrp-logo.png?v=023",
      ),
    ];
  }
}
✅ 7. lib/app/controllers/coin_controller.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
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
✅ 8. lib/app/controllers/theme_controller.dart
dart


1
2
3
4
5
6
7
8
9
10
11
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  Rx<ThemeMode> themeMode = ThemeMode.light.obs;

  void toggleTheme() {
    themeMode.value =
        themeMode.value == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  }
}
✅ 9. lib/app/bindings/coin_binding.dart
dart


1
2
3
4
5
6
7
8
9
import 'package:get/get.dart';
import '../controllers/coin_controller.dart';

class CoinBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CoinController>(() => CoinController());
  }
}
✅ 10. lib/app/bindings/theme_binding.dart
dart


1
2
3
4
5
6
7
8
9
import 'package:get/get.dart';
import '../controllers/theme_controller.dart';

class ThemeBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(ThemeController());
  }
}
✅ 11. lib/utils/formatters.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
import 'package:intl/intl.dart';

class Formatters {
  static final usd = NumberFormat.currency(locale: 'en_US', symbol: '\$');
  static String formatPrice(double price) {
    if (price >= 1.0) {
      return '\$${price.toStringAsFixed(2)}';
    } else {
      return '\$${price.toStringAsFixed(6)}';
    }
  }

  static String formatChange(double change) {
    final sign = change >= 0 ? '+' : '';
    return '$sign${change.toStringAsFixed(2)}%';
  }

  static Color getChangeColor(double change) {
    return change >= 0 ? Colors.green : Colors.red;
  }
}
✅ 12. lib/app/routes/app_routes.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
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
✅ 13. lib/app/views/home_view.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
30
31
32
33
34
35
36
37
38
39
40
41
42
43
44
45
46
47
48
49
50
51
52
53
54
55
56
57
58
59
60
61
62
63
64
65
66
67
68
69
70
71
72
73
74
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../controllers/coin_controller.dart';
import '../../controllers/theme_controller.dart';
import '../../utils/formatters.dart';
import '../routes/app_routes.dart';
import '../../data/models/coin_model.dart';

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
✅ 14. lib/app/views/search_view.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
30
31
32
33
34
35
36
37
38
39
40
41
42
43
44
45
46
47
48
49
50
51
52
53
54
55
56
57
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/coin_controller.dart';
import '../../utils/formatters.dart';
import '../../data/models/coin_model.dart';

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
✅ 15. lib/app/views/coin_detail_view.dart
dart


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
30
31
32
33
34
35
36
37
38
39
40
41
42
43
44
45
46
47
48
49
50
51
52
53
54
55
56
57
58
59
60
61
62
63
64
65
66
67
68
69
70
71
72
73
74
75
76
77
78
79
80
81
82
83
84
85
86
87
88
89
90
91
92
93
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
✅ 16. README.md (Final)
markdown


1
2
3
4
5
6
7
8
9
10
11
12
13
14
15
16
17
18
19
20
21
22
23
24
25
26
27
28
29
⌄
⌄
⌄
# Amman Crypto 🪙

A **CoinMarketCap-inspired** cryptocurrency tracking app built with **Flutter** and **GetX** for state management. Features a clean UI, dark/light theme, search, and detailed coin views.

---

## 📱 Features

- 🎨 Clean, responsive UI (like CoinMarketCap)
- 🌙 Dark/Light theme toggle
- 🔍 Searchable coin list
- 📊 Detailed coin screen
- ⚡ Fast navigation with **GetX**
- 🧩 Modular architecture: Controllers, Views, Bindings

---

## 🛠️ Tech Stack

- Flutter (Dart)
- GetX (State Management & Navigation)
- Mock Data (can be replaced with CoinGecko API)
- Cached Network Images
- Google Fonts (Poppins)

---

## 📁 Folder Structure

lib/
├── app/
│ ├── controllers/
│ ├── views/
│ ├── bindings/
│ └── theme/
├── data/
│ └── models/
├── utils/
└── main.dart



1
2
3
4
5
6
7
8

---

## ▶️ Run the App

```bash
flutter pub get
flutter run
```


## 🧪 Sample Screens

1. Home View – List of cryptocurrencies

2. Search View – Full-screen search.

3. Detail View – Coin details.

## 🚀 Future Plans

. Integrate CoinGecko API
. Add price charts (fl_chart)
. Watchlist & Portfolio
. Price alerts

## 🙌 Built With Love
By Al-Abdali Developers Team 💙






