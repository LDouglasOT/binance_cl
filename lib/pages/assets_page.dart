import 'package:flutter/material.dart';

const _bg = Color(0xFF202630);
const _card = Color(0xFF29313D);
const _button = Color(0xFF343D4B);
const _text = Color(0xFFEAECEF);
const _grey = Color(0xFF848E9C);
const _green = Color(0xFF2EBD85);

TextStyle _s(double size, [Color c = _text, FontWeight w = FontWeight.w400]) =>
    TextStyle(fontSize: size, color: c, fontWeight: w, height: 1.3);

class AssetsPage extends StatefulWidget {
  const AssetsPage({super.key});
  @override
  State<AssetsPage> createState() => _AssetsPageState();
}

class _AssetsPageState extends State<AssetsPage> {
  bool hidden = false;

  static const _coins = [
    ('USDT', 'TetherUS', '\$1.00', '4.53%', '₮', Color(0xFF009393)),
    ('BTC', 'Bitcoin', '\$50,014.25', '192.87%', '₿', Color(0xFFF7931A)),
    ('ETH', 'Ethereum', '\$1,602.36', '243.38%', 'Ξ', Color(0xFF627EEA)),
  ];

  @override
  Widget build(BuildContext context) => Material(
        color: _bg,
        child: SafeArea(
          bottom: false,
          child: ListView(padding: const EdgeInsets.symmetric(horizontal: 16), children: [
            SizedBox(
                height: 52,
                child: Center(child: Text('Assets', style: _s(17, _text, FontWeight.w600)))),
            const SizedBox(height: 14),
            Row(children: [
              Text('Est. Total Value', style: _s(13)),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: () => setState(() => hidden = !hidden),
                child: Icon(
                    hidden ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    size: 15,
                    color: _grey),
              ),
            ]),
            const SizedBox(height: 4),
            Text(hidden ? '******' : '\$0.00', style: _s(30, _text, FontWeight.w700)),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
              decoration:
                  BoxDecoration(color: _card, borderRadius: BorderRadius.circular(12)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text('Crypto', style: _s(13, _grey)),
                for (var i = 0; i < _coins.length; i++) ...[
                  if (i > 0) Divider(height: 1, color: _button.withOpacity(.6)),
                  _coin(_coins[i]),
                ],
              ]),
            ),
            const SizedBox(height: 16),
            _btn('View More Coins', height: 39, color: _card),
            const SizedBox(height: 16),
          ]),
        ),
      );

  Widget _btn(String label, {required double height, required Color color}) => SizedBox(
        height: height,
        child: TextButton(
          style: TextButton.styleFrom(
              backgroundColor: color,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(height > 30 ? 8 : 5))),
          onPressed: () {},
          child: Text(label, style: _s(13, _text, FontWeight.w500)),
        ),
      );

  Widget _coin((String, String, String, String, String, Color) c) {
    final (symbol, name, price, apr, glyph, color) = c;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(children: [
        Row(children: [
          CircleAvatar(
              radius: 12,
              backgroundColor: color,
              child: Text(glyph, style: _s(14, Colors.white, FontWeight.w700))),
          const SizedBox(width: 8),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(symbol, style: _s(13, _text, FontWeight.w600)),
              Text(name, style: _s(11.5, _grey)),
            ]),
          ),
          SizedBox(width: 93, child: _btn('Add Funds', height: 28, color: _button)),
        ]),
        const SizedBox(height: 17),
        Padding(
          padding: const EdgeInsets.only(left: 32),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(price, style: _s(15, _text, FontWeight.w600)),
                const SizedBox(height: 2),
                Text('Last Price', style: _s(11.5, _grey)),
              ]),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(apr, style: _s(15, _green, FontWeight.w600)),
              const SizedBox(height: 2),
              Text('APR', style: _s(11.5, _grey)),
            ]),
          ]),
        ),
      ]),
    );
  }
}