import 'package:flutter/material.dart';
import '../components/order_book.dart';
import '../components/panel.dart';
import '../utils/format.dart';
import '../utils/theme.dart';

class TradePage extends StatefulWidget {
  const TradePage({super.key});
  @override
  State<TradePage> createState() => _TradePageState();
}

class _TradePageState extends State<TradePage> {
  bool buy = true;
  final price = TextEditingController(text: '50009.40');
  final amount = TextEditingController();

  @override
  void dispose() {
    price.dispose();
    amount.dispose();
    super.dispose();
  }

  Widget _field(TextEditingController c, String label) => Padding(
        padding: const EdgeInsets.only(top: 12),
        child: TextField(
          controller: c,
          onChanged: (_) => setState(() {}),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
              labelText: label, border: const OutlineInputBorder()),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final total =
        (double.tryParse(price.text) ?? 0) * (double.tryParse(amount.text) ?? 0);
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Heading('BTC/USDT  +1.20%'),
      const Panel(child: OrderBook()),
      Panel(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: true, label: Text('Buy')),
              ButtonSegment(value: false, label: Text('Sell')),
            ],
            selected: {buy},
            onSelectionChanged: (s) => setState(() => buy = s.first),
          ),
          _field(price, 'Limit price (USDT)'),
          _field(amount, 'Amount (BTC)'),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text('Total: ${money(total)} USDT\nAvailable: 0.00 USDT',
                style: const TextStyle(color: muted)),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: buy ? up : down),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Add funds to place an order'))),
            child: Text(buy ? 'Buy BTC' : 'Sell BTC'),
          ),
        ]),
      ),
      const Center(child: Text('No open orders')),
    ]);
  }
}
