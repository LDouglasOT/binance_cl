import 'package:flutter/material.dart';
import '../components/coin_tile.dart';
import '../components/panel.dart';
import '../models/coin.dart';
import '../utils/theme.dart';

class AssetsPage extends StatelessWidget {
  const AssetsPage({super.key});
  @override
  Widget build(BuildContext context) =>
      ListView(padding: const EdgeInsets.all(16), children: [
        const Heading('Assets'),
        const Text('Estimated total value', style: TextStyle(color: muted)),
        const Text('\$0.00',
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        FilledButton(onPressed: () {}, child: const Text('Add funds')),
        const SizedBox(height: 16),
        Panel(
          child: Column(children: [
            for (final c in coins) CoinTile(c, showApr: true),
          ]),
        ),
      ]);
}
