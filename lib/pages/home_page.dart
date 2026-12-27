import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'empty_page.dart';

const _bg = Color(0xFF121417);
const _card = Color(0xFF1C1F24);
const _toggle = Color(0xFF2A2D35);
const _input = Color(0xFF1E2025);
const _tile = Color(0xFF23262C);
const _text = Color(0xFFEAECEF);
const _grey = Color(0xFF7C828D);
const _section = Color(0xFF6E7480);
const _green = Color(0xFF0ECB81);
const _wash = Color(0xFF133830);
const _accent = Color(0xFFF0B90B);
const _cta = Color(0xFFF3BA2F);
const _onCta = Color(0xFF181A1F);
const _footer = Color(0xFF14161A);

TextStyle _s(double size, [Color color = _text, FontWeight w = FontWeight.w600]) =>
    TextStyle(fontSize: size, color: color, fontWeight: w);

void _open(BuildContext context, String title) => Navigator.push(
    context, MaterialPageRoute(builder: (_) => EmptyPage(title)));

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Exchange and Wallet show the same content; only the highlight moves.
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
          statusBarColor: _bg, systemNavigationBarColor: _footer),
      child: Material(
      color: _bg,
      child: SafeArea(
        bottom: false,
        child: Column(children: [
          Padding(padding: const EdgeInsets.fromLTRB(16, 10, 16, 10), child: _header()),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _search(),
                const SizedBox(height: 18),
                _balance(),
                const SizedBox(height: 20),
                _actions(),
                const SizedBox(height: 20),
                Row(children: [
                  Expanded(child: _priceCard()),
                  const SizedBox(width: 14),
                  Expanded(child: _p2pCard()),
                ]),
                const SizedBox(height: 16),
                _markets(),
              ],
            ),
          ),
          _discover(),
        ]),
      ),
    ));
  }

  Widget _tap(String title, Widget child) =>
      InkWell(onTap: () => _open(context, title), child: child);

  Widget _header() => Row(children: [
        _tap('Profile', const CircleAvatar(radius: 16, backgroundColor: _card,
            child: Icon(Icons.person, size: 20, color: _accent))),
        const SizedBox(width: 14),
        _tap('Support', const Icon(Icons.headphones_outlined, color: _text)),
        Expanded(
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(color: _toggle, borderRadius: BorderRadius.circular(10)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                for (final (i, label) in ['Exchange', 'Wallet'].indexed)
                  GestureDetector(
                    onTap: () => setState(() => tab = i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                          color: tab == i ? _input : Colors.transparent,
                          borderRadius: BorderRadius.circular(8)),
                      child: Text(label, style: _s(13, tab == i ? _text : _grey, FontWeight.w700)),
                    ),
                  ),
              ]),
            ),
          ),
        ),
        _tap('Rewards', const Icon(Icons.local_activity_outlined, color: _text)),
        const SizedBox(width: 14),
        _tap('Messages', const Badge(label: Text('99+'), backgroundColor: _accent,
            textColor: _onCta, child: Icon(Icons.comment_outlined, color: _text))),
      ]);

  Widget _search() => _tap('Search', Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(color: _input, borderRadius: BorderRadius.circular(8)),
        child: Row(children: [
          const Icon(Icons.search, color: _grey),
          const SizedBox(width: 8),
          Expanded(child: Text('Search coins', style: _s(13, _grey))),
          const Icon(Icons.crop_free, color: _grey, size: 20),
        ]),
      ));

  Widget _balance() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text('Est. Total Value (BTC)', style: _s(13)),
          const Icon(Icons.keyboard_arrow_up, size: 18, color: _text),
        ]),
        Row(children: [
          Expanded(child: Text('0.00', style: _s(36, _text, FontWeight.w800))),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: _cta, foregroundColor: _onCta,
                padding: const EdgeInsets.symmetric(horizontal: 22),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
            onPressed: () => _open(context, 'Add Funds'),
            child: const Text('Add Funds', style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ]),
        Text('≈\$0.00', style: _s(12, _grey)),
        const SizedBox(height: 6),
        Row(children: [
          Text("Today's PNL  ", style: _s(12)),
          Text('\$0.00 (0.00%)', style: _s(12, _grey)),
          const Icon(Icons.keyboard_arrow_down, size: 16, color: _grey),
        ]),
      ]);

  Widget _action(IconData icon, String label, [String? title]) => _tap(
        title ?? label,
        Column(children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(color: _tile, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: _text, size: 22),
          ),
          const SizedBox(height: 8),
          Text(label, style: _s(11)),
        ]),
      );

  Widget _actions() => Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        _action(Icons.add_card_outlined, 'Add Funds'),
        _action(Icons.person_add_alt, 'Referral'),
        _action(Icons.shopping_bag_outlined, 'Earn'),
        _action(Icons.people_alt_outlined, 'P2P'),
        _action(Icons.grid_view_outlined, 'More'),
      ]);

  Widget _box(Widget child, {double? height}) => Container(
        height: height,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: _card, borderRadius: BorderRadius.circular(12)),
        child: child,
      );

  Widget _coinIcon(String letter, Color color) => CircleAvatar(
      radius: 14, backgroundColor: color,
      child: letter == '₿'
          ? const Icon(Icons.currency_bitcoin, size: 18, color: Colors.white)
          : Text(letter, style: _s(14, Colors.white, FontWeight.w800)));

  Widget _priceCard() => _box(
        height: 166,
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            _coinIcon('B', const Color(0xFFF0B90B)),
            const SizedBox(width: 8),
            Text('BNB', style: _s(13, _grey)),
          ]),
          const SizedBox(height: 14),
          Text('469.9', style: _s(16, _text, FontWeight.w700)),
          Text('▲ 0.75%', style: _s(12, _green)),
          const SizedBox(height: 8),
          Expanded(child: CustomPaint(size: Size.infinite, painter: _Spark())),
        ]),
      );

  Widget _p2pCard() => _box(
        height: 166,
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _tap('P2P Orders', Row(children: [
            Expanded(child: Text('P2P Orders', style: _s(13, _grey))),
            const Icon(Icons.chevron_right, color: _grey, size: 18),
          ])),
          const SizedBox(height: 14),
          FittedBox(child: Text('Buy/Sell Crypto with UGX', style: _s(12, _grey))),
          const Spacer(),
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
            for (final (icon, label) in [(Icons.people_alt_outlined, 'P2P'), (Icons.manage_search, 'Find Offer')])
              _tap(label, Column(children: [
                Icon(icon, color: _text),
                const SizedBox(height: 8),
                Text(label, style: _s(11)),
              ])),
          ]),
          const SizedBox(height: 8),
        ]),
      );

  Widget _tabs(List<String> labels, String active, double size) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(children: [
          for (final l in labels)
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: _tap(l, Text(l, style: _s(size, l == active ? _text : _section, FontWeight.w700))),
            ),
        ]),
      );

  Widget _coinRow(String symbol, String name, String price, String change, Color color) => _tap(
        symbol,
        Padding(
          padding: const EdgeInsets.only(top: 18),
          child: Row(children: [
            _coinIcon(symbol == 'BTC' ? '₿' : symbol[0], color),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Text(symbol, style: _s(14, _text, FontWeight.w700)),
                  const Icon(Icons.local_fire_department, size: 14, color: Colors.orange),
                ]),
                Text(name, style: _s(12, _grey)),
              ]),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(price, style: _s(14, _text, FontWeight.w700)),
              Text('\$$price', style: _s(12, _grey)),
            ]),
            const SizedBox(width: 16),
            Container(
              width: 76, height: 30,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: _green, borderRadius: BorderRadius.circular(6)),
              child: Text(change, style: _s(13, Colors.white, FontWeight.w700)),
            ),
          ]),
        ),
      );

  Widget _markets() => _box(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 4),
        _tabs(['Favorites', 'Hot', 'TradFi', 'Alpha', 'New', 'Gainers'], 'Hot', 15),
        const SizedBox(height: 18),
        _tabs(['Crypto', 'Futures', 'US Stocks', 'bStocks'], 'Crypto', 13),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(child: Text('Name', style: _s(11, _grey))),
          Text('Last Price', style: _s(11, _grey)),
          SizedBox(width: 92, child: Text('24h chg%', textAlign: TextAlign.right, style: _s(11, _grey))),
        ]),
        _coinRow('BNB', 'BNB', '469.9', '+0.75%', const Color(0xFFF0B90B)),
        _coinRow('BTC', 'Bitcoin', '49,988.43', '+1.27%', const Color(0xFFF7931A)),
      ]));

  Widget _discover() => Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
        child: Row(children: [
          Expanded(child: _tabs(['Discover', 'Following', 'Stock', 'Leaderboard', 'Campaign'], 'Discover', 15)),
          const Icon(Icons.keyboard_arrow_up, color: _grey),
        ]),
      );
}

class _Spark extends CustomPainter {
  static const points = [.55, .42, .15, .25, .4, .25, .35, .2, .45, .5,
      .75, .85, .65, .65, .95, .7, .45, .65, .75, .85, .7];

  @override
  void paint(Canvas canvas, Size size) {
    final line = Path();
    for (var i = 0; i < points.length; i++) {
      final x = size.width * i / (points.length - 1);
      final y = size.height * (1 - points[i]);
      i == 0 ? line.moveTo(x, y) : line.lineTo(x, y);
    }
    final fill = Path.from(line)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(fill, Paint()
      ..shader = const LinearGradient(
              begin: Alignment.topCenter, end: Alignment.bottomCenter,
              colors: [_wash, Color(0x00133830)])
          .createShader(Offset.zero & size));
    canvas.drawPath(line, Paint()
      ..color = _green
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}