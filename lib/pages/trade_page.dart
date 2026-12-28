import 'dart:math' as math;
import 'package:flutter/material.dart';

const _bg = Color(0xFF202630);
const _box = Color(0xFF29313D);
const _text = Color(0xFFEAECEF);
const _grey = Color(0xFF848E9C);
const _green = Color(0xFF2EBD85);
const _red = Color(0xFFF6465D);
const _yellow = Color(0xFFF0B90B);

Widget _icon(String n, [double s = 20, Color? c]) =>
    Image.asset('assets/icons/$n.png', width: s, height: s, color: c);

TextStyle _s([double size = 13, Color c = _text, FontWeight w = FontWeight.w400]) =>
    TextStyle(fontSize: size, color: c, fontWeight: w, height: 1.25,
        fontFeatures: const [FontFeature.tabularFigures()]);

class TradePage extends StatefulWidget {
  const TradePage({super.key});
  @override
  State<TradePage> createState() => _TradePageState();
}

class _TradePageState extends State<TradePage> {
  bool buy = true, margin = false, tpsl = false, iceberg = false;
  int step = 0, tab = 0;
  final price = TextEditingController(text: '50,009.40');
  final amount = TextEditingController();
  final total = TextEditingController();

  @override
  void dispose() {
    price.dispose();
    amount.dispose();
    total.dispose();
    super.dispose();
  }

  void _recalc() {
    final p = double.tryParse(price.text.replaceAll(',', '')) ?? 0;
    final a = double.tryParse(amount.text) ?? 0;
    total.text = a == 0 ? '' : (p * a).toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: _bg,
      child: SafeArea(
        bottom: false,
        child: Material(
          color: _bg,
          child: Column(children: [
            _topTabs(),
            const Divider(height: 1, color: _box),
            Expanded(
              child: ListView(padding: EdgeInsets.zero, children: [
                _pair(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Expanded(flex: 313, child: _form()),
                    const SizedBox(width: 15),
                    Expanded(flex: 209, child: _book()),
                  ]),
                ),
                const SizedBox(height: 20),
                ..._orders(),
              ]),
            ),
            _chartBar(),
          ]),
        ),
      ),
    );
  }

  Widget _topTabs() => SizedBox(
        height: 48,
        child: Row(children: [
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 15),
              children: [
                for (final t in ['Convert', 'Spot', 'Stocks', 'Prediction', 'P2P'])
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Center(
                        child: Text(t,
                            style: _s(17, t == 'Spot' ? _text : _grey, FontWeight.w600))),
                  ),
              ],
            ),
          ),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 14), child: _icon('menu', 20)),
        ]),
      );

  Widget _pair() => Padding(
        padding: const EdgeInsets.fromLTRB(15, 12, 15, 10),
        child: Row(children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Text('BTC/USDT', style: _s(17, _text, FontWeight.w700)),
              const SizedBox(width: 6),
              _icon('caret_down', 10),
            ]),
            Text('+1.20%', style: _s(12, _green, FontWeight.w500)),
          ]),
          const Spacer(),
          _icon('candles', 20),
          const SizedBox(width: 18),
          _icon('more', 22),
        ]),
      );

  Widget _side(String label, bool value, Color c) => Expanded(
        child: GestureDetector(
          onTap: () => setState(() => buy = value),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: buy == value ? c : Colors.transparent,
                borderRadius: BorderRadius.circular(7)),
            child: Text(label,
                style: _s(13, buy == value ? Colors.white : _grey, FontWeight.w600)),
          ),
        ),
      );

  Widget _shell(Widget child, [double h = 40]) => Container(
        height: h,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(color: _box, borderRadius: BorderRadius.circular(8)),
        child: child,
      );

  Widget _input(TextEditingController c, String hint, {String? label}) => _shell(
        TextField(
          controller: c,
          onChanged: (_) {
            if (c != total) _recalc();
          },
          readOnly: c == total,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: _s(14, _text, FontWeight.w500),
          cursorColor: _yellow,
          decoration: InputDecoration(
            isCollapsed: true,
            filled: false,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            labelText: label,
            labelStyle: _s(13, _grey),
            hintText: label == null ? hint : null,
            hintStyle: _s(13, _grey),
          ),
        ),
        label == null ? 40 : 42,
      );

  Widget _check(String label, bool v, VoidCallback onTap) => GestureDetector(
        onTap: () => setState(onTap),
        child: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Row(children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                  border: Border.all(color: v ? _yellow : _grey, width: 1.5),
                  borderRadius: BorderRadius.circular(4)),
              child: v ? const Icon(Icons.check, size: 12, color: _yellow) : null,
            ),
            const SizedBox(width: 8),
            Text(label, style: _s(12)),
          ]),
        ),
      );

  Widget _info(String label, String value, {Widget? after}) => Padding(
        padding: const EdgeInsets.only(top: 3),
        child: Row(children: [
          Text(label, style: _s(12, _grey)),
          if (label == 'Avbl') ...[const SizedBox(width: 4), _icon('caret_down', 7, _grey)],
          const Spacer(),
          Text(value, style: _s(12)),
          if (after != null) ...[const SizedBox(width: 4), after],
        ]),
      );

  Widget _slider() => SizedBox(
        height: 36,
        child: Stack(alignment: Alignment.center, children: [
          Container(height: 2, margin: const EdgeInsets.symmetric(horizontal: 8), color: _box),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            for (var i = 0; i < 5; i++)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => setState(() => step = i),
                child: SizedBox(
                  width: 20,
                  height: 36,
                  child: Center(
                    child: Transform.rotate(
                      angle: math.pi / 4,
                      child: Container(
                        width: i == step ? 10 : 6,
                        height: i == step ? 10 : 6,
                        decoration: BoxDecoration(
                            color: _bg,
                            border: Border.all(color: i == step ? _text : _grey)),
                      ),
                    ),
                  ),
                ),
              ),
          ]),
        ]),
      );

  Widget _form() => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Container(
          height: 36,
          decoration: BoxDecoration(
              border: Border.all(color: _box), borderRadius: BorderRadius.circular(8)),
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            _side('Buy', true, _green),
            _side('Sell', false, _red),
          ]),
        ),
        const SizedBox(height: 8),
        _shell(
            Row(children: [
              Text('Limit', style: _s(13, _text, FontWeight.w500)),
              const Spacer(),
              _icon('info', 14),
              Container(width: 1, height: 14, color: _grey.withOpacity(.3),
                  margin: const EdgeInsets.symmetric(horizontal: 10)),
              _icon('caret_down', 8, _grey),
            ]),
            36),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(child: _input(price, '', label: 'Price (USDT)')),
          const SizedBox(width: 6),
          SizedBox(width: 58, child: _shell(Center(child: Text('BBO', style: _s(13))), 42)),
        ]),
        const SizedBox(height: 8),
        _input(amount, 'Amount (BTC)'),
        _slider(),
        _input(total, 'Total (USDT)'),
        _check('TP/SL', tpsl, () => tpsl = !tpsl),
        _check('Iceberg', iceberg, () => iceberg = !iceberg),
        const SizedBox(height: 6),
        _info('Avbl', '0 USDT', after: _icon('add_circle', 14)),
        _info(buy ? 'Max Buy' : 'Max Sell', buy ? '0 BTC' : '0 USDT'),
        _info('Est. Fee', buy ? '-- BTC' : '-- USDT'),
        const SizedBox(height: 8),
        SizedBox(
          height: 37,
          child: FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: buy ? _green : _red,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Add funds to place an order'))),
            child: Text(buy ? 'Buy BTC' : 'Sell BTC',
                style: _s(14, Colors.white, FontWeight.w600)),
          ),
        ),
      ]);

  Widget _level(String p, String a, Color c, double depth) => SizedBox(
        height: 20,
        child: Stack(children: [
          Align(
            alignment: Alignment.centerRight,
            child: FractionallySizedBox(
                widthFactor: depth, heightFactor: 1,
                child: ColoredBox(color: c.withOpacity(.12))),
          ),
          Row(children: [
            Text(p, style: _s(12, c)),
            const Spacer(),
            Text(a, style: _s(12)),
          ]),
        ]),
      );

  Widget _book() => Column(children: [
        SizedBox(
          height: 36,
          child: Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            Text('Margin', style: _s(12, _text, FontWeight.w500)),
            const SizedBox(width: 6),
            SizedBox(
              width: 30,
              height: 18,
              child: FittedBox(
                  child: Switch(value: margin, onChanged: (v) => setState(() => margin = v))),
            ),
          ]),
        ),
        const SizedBox(height: 8),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Price\n(USDT)', style: _s(11, _grey)),
          const Spacer(),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Row(children: [
              Text('Amount ', style: _s(11, _grey)),
              _icon('swap', 11, _grey),
            ]),
            Text('(BTC)', style: _s(11, _grey)),
          ]),
        ]),
        for (final r in const [
          ['50,003.76', '0.00600'], ['50,003.65', '0.00020'], ['50,003.63', '0.03321'],
          ['50,003.40', '0.00625'], ['50,003.12', '0.00010'], ['50,003.11', '6.82258'],
        ])
          _level(r[0], r[1], _red, 1),
        const SizedBox(height: 4),
        Text('50,003.11', style: _s(17, _red, FontWeight.w700)),
        Text('≈ \$50,003.11', style: _s(12, _grey)),
        const SizedBox(height: 4),
        for (final r in const [
          ['50,003.10', '0.69158', .10], ['50,003.09', '0.00098', .10],
          ['50,003.00', '0.02690', .10], ['50,002.92', '0.00020', .10],
          ['50,002.83', '0.28371', .15], ['50,002.52', '0.00011', .15],
        ])
          _level(r[0] as String, r[1] as String, _green, r[2] as double),
        const SizedBox(height: 6),
        Row(children: [
          Text('18.36%', style: _s(11, _green)),
          const SizedBox(width: 4),
          Expanded(flex: 18, child: Container(height: 4, color: _green)),
          const SizedBox(width: 3),
          Expanded(flex: 82, child: Container(height: 4, color: _red)),
          const SizedBox(width: 4),
          Text('81.64%', style: _s(11, _red)),
        ]),
        const SizedBox(height: 6),
        Row(children: [
          Expanded(
            child: _shell(
                Row(children: [
                  Text('0.01', style: _s(12, _grey)),
                  const Spacer(),
                  _icon('caret_down', 7, _grey),
                ]),
                20),
          ),
          const SizedBox(width: 8),
          _icon('book_mode', 18),
        ]),
      ]);

  List<Widget> _orders() {
    const names = ['Open Orders (0)', 'Holdings', 'Bots'];
    return [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(children: [
          for (var i = 0; i < 3; i++)
            GestureDetector(
              onTap: () => setState(() => tab = i),
              child: Container(
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.only(bottom: 9),
                decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(
                            width: 2, color: tab == i ? _yellow : Colors.transparent))),
                child: Text(names[i],
                    style: _s(13, tab == i ? _text : _grey, FontWeight.w600)),
              ),
            ),
          const Spacer(),
          _icon('order_history', 20),
        ]),
      ),
      const Divider(height: 1, color: _box),
      const SizedBox(height: 24),
      Center(
        child: Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              shape: BoxShape.circle, border: Border.all(color: _grey, width: 2)),
          child: const Icon(Icons.priority_high, color: _grey, size: 18),
        ),
      ),
      const SizedBox(height: 16),
      Center(child: Text('Available Funds: 0.00 USDT', style: _s(13, _text, FontWeight.w600))),
      const SizedBox(height: 4),
      Center(child: Text('Transfer funds to your Spot wallet to trade', style: _s(12, _grey))),
      const SizedBox(height: 16),
      Center(
        child: OutlinedButton(
          onPressed: () {},
          child: Text('Transfer', style: _s(13)),
        ),
      ),
    ];
  }

  Widget _chartBar() => Container(
        height: 30,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        decoration: const BoxDecoration(border: Border(top: BorderSide(color: _box))),
        child: Row(children: [
          Text('BTC/USDT Chart', style: _s(12, _text, FontWeight.w500)),
          const Spacer(),
          _icon('caret_up', 10),
        ]),
      );
}