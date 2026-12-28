import 'package:flutter/material.dart';

const _bg = Color(0xFF202630);
const _box = Color(0xFF29313D);
const _text = Color(0xFFEAECEF);
const _grey = Color(0xFF848E9C);
const _green = Color(0xFF2EBD85);
const _red = Color(0xFFF6465D);
const _yellow = Color(0xFFFCD535);

TextStyle _s([double size = 13, Color c = _text, FontWeight w = FontWeight.w400]) =>
    TextStyle(fontSize: size, color: c, fontWeight: w, height: 1.3);

Widget _card(Widget child, {double? height}) => Container(
      height: height,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: _box, borderRadius: BorderRadius.circular(12)),
      child: child,
    );

Widget _head(String t) => Row(children: [
      Expanded(child: Text(t, style: _s(15, _text, FontWeight.w600))),
      const Icon(Icons.chevron_right, color: _grey, size: 20),
    ]);

class MarketsPage extends StatefulWidget {
  const MarketsPage({super.key});
  @override
  State<MarketsPage> createState() => _MarketsPageState();
}

class _MarketsPageState extends State<MarketsPage> {
  int tab = 0;
  static const tabs = ['For You', 'Favorites', 'Crypto', 'TradFi', 'Alpha', 'Prediction'];

  @override
  Widget build(BuildContext context) => Material(
        color: _bg,
        child: SafeArea(
          bottom: false,
          child: Column(children: [
            _search(),
            _tabs(),
            const Divider(height: 1, color: _box),
            Expanded(
              child: ListView(padding: const EdgeInsets.all(16), children: [
                _brief(),
                const SizedBox(height: 13),
                Row(children: [
                  Expanded(child: _movers()),
                  const SizedBox(width: 13),
                  Expanded(child: _ideas()),
                ]),
                const SizedBox(height: 13),
                _picks(),
              ]),
            ),
          ]),
        ),
      );

  Widget _search() => Padding(
        padding: const EdgeInsets.fromLTRB(15, 8, 12, 8),
        child: Row(children: [
          Expanded(
            child: Container(
              height: 33,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(color: _box, borderRadius: BorderRadius.circular(8)),
              child: Row(children: [
                const Icon(Icons.search, size: 18, color: _grey),
                const SizedBox(width: 6),
                Expanded(
                  child: TextField(
                    style: _s(13),
                    decoration: InputDecoration(
                      isCollapsed: true,
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      hintText: 'Search coins and trends',
                      hintStyle: _s(13, _grey),
                    ),
                  ),
                ),
              ]),
            ),
          ),
          const SizedBox(width: 10),
          const Icon(Icons.more_horiz, color: _text, size: 22),
        ]),
      );

  Widget _tabs() => SizedBox(
        height: 42,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(left: 16),
          children: [
            for (var i = 0; i < tabs.length; i++)
              GestureDetector(
                onTap: () => setState(() => tab = i),
                child: Padding(
                  padding: const EdgeInsets.only(right: 17),
                  child: IntrinsicWidth(
                    child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                      Stack(clipBehavior: Clip.none, children: [
                        Text(tabs[i], style: _s(15, tab == i ? _text : _grey, FontWeight.w500)),
                        if (tabs[i] == 'TradFi')
                          const Positioned(
                              right: -5, top: -3,
                              child: CircleAvatar(radius: 3, backgroundColor: _yellow)),
                      ]),
                      const SizedBox(height: 8),
                      Container(width: 15, height: 3, color: tab == i ? _yellow : Colors.transparent),
                    ]),
                  ),
                ),
              ),
          ],
        ),
      );

  Widget _pill(String t, Color bg, Color fg) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        color: bg,
        child: Text(t, style: _s(11, fg, FontWeight.w600)),
      );

  Widget _brief() => _card(Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                _pill('Market', Colors.white, const Color(0xFF5B4BD6)),
                _pill('Brief', const Color(0xFF5B4BD6), Colors.white),
              ]),
            ),
            const SizedBox(height: 8),
            Text('Crypto News Reports YTD US Spot Bitcoin ETF Net Outflows',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: _s(15.5, _text, FontWeight.w500).copyWith(height: 1.65)),
          ]),
        ),
        const SizedBox(width: 8),
        const CircleAvatar(
            radius: 19,
            backgroundColor: Color(0xFF4A5568),
            child: Icon(Icons.play_arrow, color: Colors.white)),
      ]));

  Widget _movers() => _card(
        height: 241,
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _head('Top Movers'),
          const SizedBox(height: 16),
          Row(children: [
            const CircleAvatar(
                radius: 12,
                backgroundColor: Color(0xFFD743E0),
                child: Text('T', style: TextStyle(color: Colors.white, fontSize: 13))),
            const SizedBox(width: 8),
            Text('THE', style: _s(15, _text, FontWeight.w500)),
          ]),
          const SizedBox(height: 6),
          Text('7D High', style: _s(15, _green, FontWeight.w500)),
          Text('1 hours ago', style: _s(13, _grey)),
          const Spacer(),
          const SizedBox(
              height: 42,
              width: double.infinity,
              child: CustomPaint(
                  painter: _Line(
                      [2, 1, 2, 1.5, 2, 1.5, 2, 2, 2, 1.5, 2, 1.5, 2, 2, 17, 19], _green))),
        ]),
      );

  Widget _ideas() => _card(
        height: 241,
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _head('Trade Ideas'),
          const SizedBox(height: 10),
          for (final (icon, label) in const [
            (Icons.candlestick_chart_outlined, 'K-line Patterns'),
            (Icons.area_chart_outlined, 'Easy Screener'),
            (Icons.stacked_line_chart, 'Quant Strategies'),
            (Icons.star_border, 'My Favorites'),
          ])
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Row(children: [
                CircleAvatar(
                    radius: 12,
                    backgroundColor: const Color(0xFF343D4B),
                    child: Icon(icon, size: 14, color: _text)),
                const SizedBox(width: 8),
                Expanded(
                    child: Text(label,
                        maxLines: 1, overflow: TextOverflow.ellipsis, style: _s(13.5))),
              ]),
            ),
        ]),
      );

  Widget _tag(String t, [Color c = _text]) => Container(
        margin: const EdgeInsets.only(left: 3),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        color: c.withOpacity(.07),
        child: Text(t, style: _s(10.5, c)),
      );

  Widget _price(String label, String value) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text(label, style: _s(11, _grey)), Text(value, style: _s(11.5, _text, FontWeight.w500))],
      );

  Widget _picks() => _card(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _head('Trader Picks'),
        const SizedBox(height: 14),
        Row(children: [
          const CircleAvatar(
              radius: 16,
              backgroundColor: Color(0xFF8B3A2B),
              child: Icon(Icons.person, color: Colors.white, size: 20)),
          const SizedBox(width: 8),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('大冰要抄底-专注交易', style: _s(15, _text, FontWeight.w500)),
              Text('Top traders by account profit in 30D', style: _s(11.5, _grey)),
            ]),
          ),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(children: [
                Text('BTCUSDT', style: _s(15, _text, FontWeight.w600)),
                _tag('Perp'),
                _tag('5X'),
                _tag('Opening Long', _green),
              ]),
            ),
          ),
          const SizedBox(width: 8),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: _yellow,
                minimumSize: const Size(56, 24),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5))),
            onPressed: () {},
            child: Text('Trade', style: _s(12, _bg, FontWeight.w600)),
          ),
        ]),
        const SizedBox(height: 10),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Expanded(
            flex: 6,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Unrealized PNL (USDT)', style: _s(11, _grey)),
              const SizedBox(height: 4),
              FittedBox(
                child: Row(children: [
                  Text('+5,796.80 ', style: _s(15, _green, FontWeight.w700)),
                  Text('+57.94%', style: _s(12, _green, FontWeight.w500)),
                ]),
              ),
              const SizedBox(height: 6),
              Row(children: [
                Expanded(child: _price('Entry Price', '44,204')),
                Expanded(child: _price('Latest Price', '50,000.8')),
              ]),
            ]),
          ),
          Expanded(
            flex: 4,
            child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              SizedBox(
                height: 54,
                width: double.infinity,
                child: Stack(children: const [
                  Positioned.fill(
                      child: CustomPaint(
                          painter: _Line(
                              [2, 6, 4, 9, 8, 11, 10, 6, 7, 5, 13, 11, 17, 15, 18, 16, 19],
                              Color(0xFFF0B90B)))),
                  Align(alignment: Alignment(-1, .7), child: _Marker('B', _green)),
                  Align(alignment: Alignment(-.1, 0), child: _Marker('B', _green)),
                  Align(alignment: Alignment(.45, -1), child: _Marker('S', _red)),
                ]),
              ),
              const SizedBox(height: 4),
              FittedBox(child: Text('Opened Time: 12-16 19:41', style: _s(10.5, _grey))),
            ]),
          ),
        ]),
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (var i = 0; i < 5; i++)
            Container(
              width: i == 0 ? 9 : 3,
              height: 3,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              color: i == 0 ? _text : _grey,
            ),
        ]),
      ]));
}

class _Marker extends StatelessWidget {
  const _Marker(this.letter, this.color);
  final String letter;
  final Color color;
  @override
  Widget build(BuildContext context) => CircleAvatar(
      radius: 7,
      backgroundColor: color,
      child: Text(letter, style: _s(9, Colors.white, FontWeight.w700)));
}

class _Line extends CustomPainter {
  const _Line(this.values, this.color);
  final List<double> values;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = size.width * i / (values.length - 1);
      final y = size.height - values[i] / 20 * size.height;
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    final area = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
        area,
        Paint()
          ..shader = LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [color.withOpacity(.3), color.withOpacity(0)])
              .createShader(Offset.zero & size));
    canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5);
  }

  @override
  bool shouldRepaint(_Line old) => false;
}