import 'dart:math' as math;
import 'package:flutter/material.dart';

const _bg = Color(0xFF202630);
const _box = Color(0xFF29313D);
const _text = Color(0xFFEAECEF);
const _grey = Color(0xFF848E9C);
const _green = Color(0xFF21AD86);
const _red = Color(0xFFF6465D);
const _yellow = Color(0xFFF0B90B);

Widget _icon(String n, [double s = 20, Color? c]) =>
    Image.asset('assets/icons/$n.png', width: s, height: s, color: c);

TextStyle _s([double size = 12.5, Color c = _text, FontWeight w = FontWeight.w400]) =>
    TextStyle(fontSize: size, color: c, fontWeight: w, height: 1.25,
        fontFeatures: const [FontFeature.tabularFigures()]);

class FuturesPage extends StatefulWidget {
  const FuturesPage({super.key});
  @override
  State<FuturesPage> createState() => _FuturesPageState();
}

class _FuturesPageState extends State<FuturesPage> {
  bool buy = true, tpsl = false, reduceOnly = false;
  int step = 0, tab = 0;

  @override
  Widget build(BuildContext context) => Material(
        color: _bg,
        child: SafeArea(
          bottom: false,
          child: Column(children: [
            _topTabs(),
            const Divider(height: 1, color: _box),
            Expanded(
              child: ListView(padding: EdgeInsets.zero, children: [
                _pair(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Expanded(flex: 222, child: _form()),
                    const SizedBox(width: 17),
                    Expanded(flex: 139, child: _book()),
                  ]),
                ),
                const SizedBox(height: 16),
                ..._positions(),
              ]),
            ),
            _chartBar(),
          ]),
        ),
      );

  Widget _topTabs() => SizedBox(
        height: 50,
        child: Row(children: [
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 16),
              children: [
                for (final t in ['USDⓈ-M', 'COIN-M', 'Options', 'Smart Money'])
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Center(
                        child: Text(t,
                            style: _s(18, t == 'USDⓈ-M' ? _text : _grey, FontWeight.w600))),
                  ),
              ],
            ),
          ),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: _icon('menu', 19)),
        ]),
      );

  Widget _pair() => Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Text('BTCUSDT', style: _s(18, _text, FontWeight.w700)),
              const SizedBox(width: 6),
              Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  color: _box,
                  child: Text('Perp', style: _s(11.5))),
              const SizedBox(width: 10),
              _icon('caret_down', 10),
            ]),
            Text('-3.60%', style: _s(12, _red, FontWeight.w500)),
          ]),
          const Spacer(),
          _icon('candles', 19),
          const SizedBox(width: 22),
          _icon('more', 20),
        ]),
      );

  Widget _shell(Widget child, {double h = 33, EdgeInsets? pad}) => Container(
        height: h,
        padding: pad ?? const EdgeInsets.symmetric(horizontal: 13),
        alignment: Alignment.center,
        decoration: BoxDecoration(color: _box, borderRadius: BorderRadius.circular(7)),
        child: child,
      );

  Widget _side(String label, bool value, Color c) => Expanded(
        child: GestureDetector(
          onTap: () => setState(() => buy = value),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: buy == value ? c : Colors.transparent,
                borderRadius: BorderRadius.circular(8)),
            child: Text(label,
                style: _s(13.5, buy == value ? Colors.white : _grey, FontWeight.w600)),
          ),
        ),
      );

  Widget _check(String label, bool v, VoidCallback onTap) => GestureDetector(
        onTap: () => setState(onTap),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 17,
            height: 17,
            decoration: BoxDecoration(
                border: Border.all(color: v ? _yellow : _grey, width: 1.5),
                borderRadius: BorderRadius.circular(4)),
            child: v ? const Icon(Icons.check, size: 13, color: _yellow) : null,
          ),
          const SizedBox(width: 9),
          Text(label, style: _s()),
        ]),
      );

  Widget _info(String label, String value) => Row(children: [
        Text(label, style: _s(12.5, _grey)),
        const Spacer(),
        Text(value, style: _s()),
      ]);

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
                  width: 18,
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
              border: Border.all(color: _box), borderRadius: BorderRadius.circular(9)),
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            _side('Buy', true, _green),
            _side('Sell', false, _red),
          ]),
        ),
        const SizedBox(height: 9),
        Row(children: [
          for (final (i, t) in ['Cross', '20x', 'S'].indexed) ...[
            if (i > 0) const SizedBox(width: 6),
            Expanded(child: _shell(Text(t, style: _s()), h: 32, pad: EdgeInsets.zero)),
          ],
        ]),
        const SizedBox(height: 9),
        _shell(Row(children: [
          Text('Limit', style: _s(13, _text, FontWeight.w500)),
          const Spacer(),
          _icon('info', 15),
          Container(width: 1, height: 14, color: _grey.withOpacity(.3),
              margin: const EdgeInsets.symmetric(horizontal: 11)),
          _icon('caret_down', 8, _grey),
        ])),
        const SizedBox(height: 9),
        Row(children: [
          Expanded(
            child: _shell(
                h: 46,
                Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('Price (USDT)', style: _s(12, _grey)),
                      TextFormField(
                        initialValue: '47951.7',
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        style: _s(13.5, _text, FontWeight.w600),
                        decoration: const InputDecoration(
                            isCollapsed: true,
                            filled: false,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none),
                      ),
                    ])),
          ),
          const SizedBox(width: 6),
          SizedBox(
              width: 70,
              child: _shell(Text('BBO', style: _s(13.5, _text, FontWeight.w500)), h: 46)),
        ]),
        const SizedBox(height: 9),
        _shell(
            h: 46,
            Row(children: [
              Expanded(
                child: TextField(
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  style: _s(13.5),
                  decoration: InputDecoration(
                      isCollapsed: true,
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      hintText: 'Amount',
                      hintStyle: _s(14, _grey)),
                ),
              ),
              Text('BTC', style: _s(13.5)),
              const SizedBox(width: 9),
              _icon('caret_down', 8, _grey),
            ])),
        _slider(),
        Row(children: [
          Text('Avbl', style: _s(12.5, _grey)),
          const Spacer(),
          Text('--', style: _s()),
          const SizedBox(width: 6),
          _icon('add_circle', 15),
        ]),
        const SizedBox(height: 10),
        Align(
            alignment: Alignment.centerLeft,
            child: _check('TP/SL', tpsl, () => tpsl = !tpsl)),
        const SizedBox(height: 13),
        Row(children: [
          _check('Reduce Only', reduceOnly, () => reduceOnly = !reduceOnly),
          const Spacer(),
          Text('GTC', style: _s()),
          const SizedBox(width: 4),
          _icon('caret_down', 8, _grey),
        ]),
        const SizedBox(height: 14),
        _info('Max', '0.000 BTC'),
        const SizedBox(height: 3),
        _info('Cost', '0.00 USDT'),
        const SizedBox(height: 9),
        Container(
          padding: const EdgeInsets.fromLTRB(7, 7, 4, 7),
          decoration: BoxDecoration(
              color: _yellow.withOpacity(.1),
              border: Border.all(color: _yellow.withOpacity(.45)),
              borderRadius: BorderRadius.circular(8)),
          child: Text('⚡ Activate Futures Account to start Trading',
              style: _s(12.5, _yellow)),
        ),
        const SizedBox(height: 7),
        SizedBox(
          height: 39,
          child: FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: buy ? _green : _red,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
            onPressed: () {},
            child: FittedBox(
                child: Text('Activate Futures Account',
                    style: _s(13.5, Colors.white, FontWeight.w600))),
          ),
        ),
      ]);

  Widget _level(String p, String a, Color c, double depth) => SizedBox(
        height: 21.5,
        child: Stack(children: [
          Align(
            alignment: Alignment.centerRight,
            child: FractionallySizedBox(
                widthFactor: depth, heightFactor: 1,
                child: ColoredBox(color: c.withOpacity(.12))),
          ),
          Row(children: [
            Text(p, style: _s(12.5, c)),
            const Spacer(),
            Text(a, style: _s()),
          ]),
        ]),
      );

  Widget _book() => Column(children: [
        Align(
          alignment: Alignment.centerRight,
          child: Text('Funding (8h) /\nCountdown',
              textAlign: TextAlign.right, style: _s(12, _grey)),
        ),
        const SizedBox(height: 4),
        FittedBox(child: Text('0.00150%/07:29:20', style: _s(12))),
        const SizedBox(height: 6),
        Row(children: [
          Text('Price\n(USDT)', style: _s(11.5, _grey)),
          const Spacer(),
          Text('Amount\n(BTC)', textAlign: TextAlign.right, style: _s(11.5, _grey)),
        ]),
        const SizedBox(height: 4),
        for (final (p, a) in const [
          ('47,954.4', '0.002'), ('47,954.3', '0.003'), ('47,954.2', '0.002'),
          ('47,954.0', '0.004'), ('47,953.9', '0.002'), ('47,953.5', '0.004'),
          ('47,953.4', '9.767'),
        ])
          _level(p, a, _red, 1),
        const SizedBox(height: 5),
        Text('47,953.4', style: _s(18, _green, FontWeight.w700)),
        Text('47,956.4', style: _s(12.5, _grey)),
        const SizedBox(height: 5),
        for (final (p, a) in const [
          ('47,953.3', '0.855'), ('47,953.2', '0.006'), ('47,952.7', '0.002'),
          ('47,952.5', '0.004'), ('47,952.4', '0.002'), ('47,952.2', '0.004'),
          ('47,952.0', '0.010'),
        ])
          _level(p, a, _green, .09),
        const SizedBox(height: 2),
        Row(children: [
          Text('12.65%', style: _s(11, _green)),
          const SizedBox(width: 3),
          Expanded(flex: 13, child: Container(height: 4, color: _green)),
          const SizedBox(width: 3),
          Expanded(flex: 87, child: Container(height: 4, color: _red)),
          const SizedBox(width: 3),
          Text('87.35%', style: _s(11, _red)),
        ]),
        const SizedBox(height: 7),
        Row(children: [
          Expanded(
            child: _shell(
                Row(children: [
                  Text('0.1', style: _s(12, _grey)),
                  const Spacer(),
                  _icon('caret_down', 8, _grey),
                ]),
                h: 24,
                pad: const EdgeInsets.symmetric(horizontal: 9)),
          ),
          const SizedBox(width: 8),
          _icon('book_mode', 19),
        ]),
      ]);

  List<Widget> _positions() => [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(children: [
            for (final (i, n) in ['Positions (0)', 'Open Orders (0)', 'Bots'].indexed)
              GestureDetector(
                onTap: () => setState(() => tab = i),
                child: Container(
                  margin: const EdgeInsets.only(right: 18),
                  padding: const EdgeInsets.only(bottom: 9),
                  decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(
                              width: 2.5, color: tab == i ? _yellow : Colors.transparent))),
                  child: Text(n,
                      style: _s(14, tab == i ? _text : _grey, FontWeight.w600)),
                ),
              ),
            const Spacer(),
            _icon('order_history', 19),
          ]),
        ),
        const Divider(height: 1, color: _box),
        const SizedBox(height: 80),
      ];

  Widget _chartBar() => Container(
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const BoxDecoration(border: Border(top: BorderSide(color: _box))),
        child: Row(children: [
          Text('BTCUSDT Perp Chart', style: _s(12.5, _text, FontWeight.w600)),
          const Spacer(),
          _icon('caret_up', 9),
        ]),
      );
}