import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_icons.dart';
import 'empty_page.dart';
import 'welcome_transition.dart';

const _bg = Color(0xFF1E252F);
const _card = Color(0xFF282E3A);
const _toggle = Color(0xFF282E3A);
const _input = Color(0xFF343B47);
const _tile = Color(0xFF2B313D);
const _text = Color(0xFFEAECEF);
const _grey = Color(0xFF7D8694);
const _section = Color(0xFF7D8694);
const _green = Color(0xFF2EBD85);
const _wash = Color(0xFF1F4B44);
const _accent = Color(0xFFF0B90B);
const _cta = Color(0xFFFCD535);
const _onCta = Color(0xFF181A1F);
const _footer = Color(0xFF1E252F);

/// True while the Wallet tab is selected. ShellPage listens to this.
final walletMode = ValueNotifier(false);

TextStyle _s(double size, [Color color = _text, FontWeight w = FontWeight.w600]) =>
    TextStyle(fontSize: size, color: color, fontWeight: w);

Widget _icon(String path, double size, [Color? tint]) =>
    Image.asset(path, width: size, height: size, color: tint);

void _open(BuildContext context, String title) => Navigator.push(
    context, MaterialPageRoute(builder: (_) => FuturesPage()));

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool get wallet => walletMode.value;

  void _switchMode(bool toWallet) {
    if (wallet == toWallet) return;
    showWelcome(context, wallet: toWallet, onCovered: () {
      if (mounted) setState(() => walletMode.value = toWallet);
    });
  }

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
                children: wallet ? _wallet() : [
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
            if (!wallet) _discover(),
          ]),
        ),
      ),
    );
  }

  List<Widget> _wallet() => [
        _tap('Search', _box(Row(children: [
          Expanded(child: Text('Search', style: _s(14, _grey))),
          _icon(AppIcons.search, 18, _grey),
        ]))),
        const SizedBox(height: 18),
        _tap('My wallet', Row(children: [
          const Icon(Icons.account_balance_wallet, size: 18, color: _accent),
          const SizedBox(width: 10),
          Text('My wallet', style: _s(14)),
          const Icon(Icons.chevron_right, size: 20, color: _text),
          const SizedBox(width: 8),
          const Icon(Icons.copy_outlined, size: 18, color: _text),
        ])),
        Row(children: [
          Expanded(child: Text('\$0', style: _s(40, _text, FontWeight.w800))),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: _cta, foregroundColor: _onCta,
                minimumSize: const Size(132, 46),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
            onPressed: () => _open(context, 'Receive'),
            child: const Text('Receive', style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ]),
        Text('1D  \$0 (0%)', style: _s(13, _grey)),
        const SizedBox(height: 22),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          for (final (icon, label) in [
            (Icons.event_note_outlined, 'Alpha'),
            (Icons.candlestick_chart_outlined, 'Stocks'),
            (null, 'DeFi'),
            (Icons.casino_outlined, 'Gacha'),
            (null, 'More'),
          ])
            icon == null
                ? _action(label == 'DeFi' ? AppIcons.earn : AppIcons.more, label)
                : _tap(label, Column(children: [
                    Container(
                      width: 44, height: 44,
                      decoration: BoxDecoration(color: _tile, borderRadius: BorderRadius.circular(12)),
                      child: Icon(icon, color: _text),
                    ),
                    const SizedBox(height: 8),
                    Text(label, style: _s(11)),
                  ])),
        ]),
        const SizedBox(height: 22),
        _promo(),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(child: _tracker()),
          const SizedBox(width: 14),
          Expanded(child: _game()),
        ]),
        const SizedBox(height: 16),
        _holdings(),
      ];

  Widget _promo() => _tap('RWA Earn Season', _box(Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Subscribe to Share \$1,100,000 Rewards with RWA Earn Season', style: _s(15)),
            const SizedBox(height: 6),
            Text('Join Now >', style: _s(13, _accent)),
          ]),
        ),
        const SizedBox(width: 10),
        const Icon(Icons.account_balance, size: 56, color: _accent),
      ])));

  Widget _cardTitle(String title) => Row(children: [
        Expanded(child: Text(title, style: _s(14, _grey))),
        const Icon(Icons.chevron_right, color: _grey, size: 18),
      ]);

  Widget _tracker() => _tap('Tracker', _box(
        height: 130,
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _cardTitle('Tracker'),
          const Spacer(),
          Text('GMC', style: _s(18, _text, FontWeight.w700)),
          const SizedBox(height: 6),
          Text('2 Traders Calls', style: _s(12, _grey)),
        ]),
      ));

  Widget _game() => _tap('NBA', _box(
        height: 130,
        Column(children: [
          _cardTitle('NBA'),
          const Spacer(),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('SAS', style: _s(13)),
            Text('12-28\n04:00', textAlign: TextAlign.center, style: _s(12, _grey)),
            Text('ATL', style: _s(13)),
          ]),
          const Spacer(),
        ]),
      ));

  Widget _holdings() => _box(
        height: 220,
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.star, color: _grey),
            const SizedBox(width: 18),
            Expanded(child: _tabs(['Holdings', 'Trending', 'Stocks', 'Perps', 'Predictions'], 'Holdings', 15)),
          ]),
          const SizedBox(height: 18),
          _tabs(['Value', 'Profits', 'Losses', 'Recently Traded'], 'Value', 13),
        ]),
      );

  Widget _tap(String title, Widget child) =>
      InkWell(onTap: () => _open(context, title), child: child);

  Widget _header() => Row(children: [
        wallet
            ? _tap('Menu', const Icon(Icons.menu, color: _text))
            : _tap('Profile', _icon(AppIcons.trophy, 34)),
        const SizedBox(width: 14),
        _tap('Support', _icon(AppIcons.headset, 24)),
        Expanded(
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(color: _toggle, borderRadius: BorderRadius.circular(10)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                for (final (i, label) in ['Exchange', 'Wallet'].indexed)
                  GestureDetector(
                    onTap: () => _switchMode(i == 1),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                          color: wallet == (i == 1) ? _input : Colors.transparent,
                          borderRadius: BorderRadius.circular(8)),
                      child: Text(label, style: _s(13, wallet == (i == 1) ? _text : _grey, FontWeight.w700)),
                    ),
                  ),
              ]),
            ),
          ),
        ),
        wallet
            ? _tap('Scan', _icon(AppIcons.scan, 24))
            : _tap('Rewards', _icon(AppIcons.gift, 24)),
        const SizedBox(width: 14),
        _tap('Messages', wallet
            ? const Icon(Icons.chat_outlined, color: _text)
            : _icon(AppIcons.chat, 28)),
      ]);

  Widget _search() => _tap('Search', Container(
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(color: _card, borderRadius: BorderRadius.circular(8)),
        child: Row(children: [
          _icon(AppIcons.search, 18, _grey),
          const SizedBox(width: 10),
          Expanded(child: Text('Search coins', style: _s(13, _grey))),
          _icon(AppIcons.scan, 18, _grey),
        ]),
      ));

  Widget _balance() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text('Est. Total Value (USDT)', style: _s(13)),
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

  Widget _action(String icon, String label) => _tap(
        label,
        Column(children: [
          Container(
            width: 44, height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: _tile, borderRadius: BorderRadius.circular(12)),
            child: _icon(icon, 24),
          ),
          const SizedBox(height: 8),
          Text(label, style: _s(11)),
        ]),
      );

  Widget _actions() => Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        _action(AppIcons.addFunds, 'Add Funds'),
        _action(AppIcons.referral, 'Referral'),
        _action(AppIcons.earn, 'Earn'),
        _action(AppIcons.p2p, 'P2P'),
        _action(AppIcons.more, 'More'),
      ]);

  Widget _box(Widget child, {double? height}) => Container(
        height: height,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: _card, borderRadius: BorderRadius.circular(12)),
        child: child,
      );

  Widget _priceCard() => _box(
        height: 166,
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            _icon(AppIcons.coinBnb, 28),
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
            for (final (icon, label) in [
              (AppIcons.p2pOrders, 'P2P'),
              (AppIcons.findOffer, 'Find Offer'),
            ])
              _tap(label, Column(children: [
                _icon(icon, 28),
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

  Widget _coinRow(String symbol, String name, String price, String change, String icon) => _tap(
        symbol,
        Padding(
          padding: const EdgeInsets.only(top: 18),
          child: Row(children: [
            _icon(icon, 30),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Text(symbol, style: _s(14, _text, FontWeight.w700)),
                  const SizedBox(width: 4),
                  const Icon(Icons.local_fire_department_outlined, size: 15, color: _accent),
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
        _coinRow('BNB', 'BNB', '469.9', '+0.75%', AppIcons.coinBnb),
        _coinRow('BTC', 'Bitcoin', '49,988.43', '+1.27%', AppIcons.coinBtc),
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
              colors: [_wash, Color(0x001F4B44)])
          .createShader(Offset.zero & size));
    canvas.drawPath(line, Paint()
      ..color = _green
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}