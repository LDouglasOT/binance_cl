import 'package:flutter/material.dart';

class Coin {
  const Coin(this.symbol, this.name, this.price, this.change, this.apr,
      this.color, this.trend);
  final String symbol, name;
  final double price, change, apr;
  final Color color;
  final List<double> trend;
}

// Demo data. Replace with your API.
const coins = [
  Coin('BTC', 'Bitcoin', 50003.11, 1.20, 192.87, Color(0xFFE8913A),
      [3, 4, 3.5, 5, 4.6, 6, 7]),
  Coin('ETH', 'Ethereum', 1602.36, -0.42, 243.38, Color(0xFF6B7FE3),
      [6, 5, 5.5, 4, 4.8, 4, 3.6]),
  Coin('BNB', 'BNB', 469.90, 0.75, 2.10, Color(0xFFB59B3C),
      [4, 3, 4, 3.4, 5, 6, 5.5]),
  Coin('USDT', 'TetherUS', 1.00, 0.01, 4.53, Color(0xFF229E8A),
      [5, 5, 5.1, 5, 5, 5.1, 5]),
];
