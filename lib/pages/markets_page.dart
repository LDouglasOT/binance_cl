import 'package:flutter/material.dart';
import '../components/coin_tile.dart';
import '../components/panel.dart';
import '../models/coin.dart';
import '../utils/theme.dart';

class MarketsPage extends StatefulWidget {
  const MarketsPage({super.key});
  @override
  State<MarketsPage> createState() => _MarketsPageState();
}

class _MarketsPageState extends State<MarketsPage> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    final found = coins.where((c) =>
        '${c.symbol} ${c.name}'.toLowerCase().contains(query.toLowerCase()));
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Heading('Markets'),
      TextField(
        onChanged: (v) => setState(() => query = v),
        decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search),
            hintText: 'Search coins',
            border: OutlineInputBorder()),
      ),
      const SizedBox(height: 12),
      for (final c in found) CoinTile(c),
      const SizedBox(height: 12),
      const Panel(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Market brief', style: TextStyle(color: accent)),
          SizedBox(height: 8),
          Text('Spot Bitcoin ETFs report net outflows this year'),
        ]),
      ),
      Panel(
        child: Wrap(spacing: 8, children: [
          for (final idea in [
            'Candle patterns',
            'Screener',
            'Strategies',
            'Favorites'
          ])
            ActionChip(label: Text(idea), onPressed: () {}),
        ]),
      ),
    ]);
  }
}
