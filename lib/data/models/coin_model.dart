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