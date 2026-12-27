import 'package:flutter/material.dart';
import '../models/coin.dart';
import '../utils/format.dart';
import '../utils/theme.dart';
import 'sparkline.dart';

class CoinTile extends StatelessWidget {
  const CoinTile(this.coin, {super.key, this.showApr = false});
  final Coin coin;
  final bool showApr;
  @override
  Widget build(BuildContext context) {
    final color = showApr || coin.change >= 0 ? up : down;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
          backgroundColor: coin.color,
          foregroundColor: Colors.white,
          child: Text(coin.symbol[0])),
      title: Text(coin.symbol),
      subtitle: Text(coin.name, style: const TextStyle(color: muted)),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        if (!showApr)
          SizedBox(width: 56, height: 24, child: Sparkline(coin.trend, color)),
        const SizedBox(width: 16),
        Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('\$${money(coin.price)}',
                  style: const TextStyle(fontSize: 14)),
              Text(showApr ? '${coin.apr}% APR' : percent(coin.change),
                  style: TextStyle(color: color)),
            ]),
      ]),
    );
  }
}
