import 'package:flutter/material.dart';
import '../models/order_level.dart';
import '../utils/format.dart';
import '../utils/theme.dart';

class OrderBook extends StatelessWidget {
  const OrderBook({super.key});

  Widget _side(String title, List<OrderLevel> levels, Color color) => Expanded(
        child: Column(children: [
          Text(title, style: const TextStyle(color: muted)),
          for (final l in levels)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(money(l.price),
                        style: TextStyle(color: color, fontSize: 12)),
                    Text(l.amount.toStringAsFixed(5),
                        style: const TextStyle(fontSize: 12)),
                  ]),
            ),
        ]),
      );

  @override
  Widget build(BuildContext context) => Row(children: [
        _side('Bids (BTC)', bids, up),
        const SizedBox(width: 16),
        _side('Asks (BTC)', asks, down),
      ]);
}
