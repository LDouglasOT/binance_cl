import 'package:flutter/material.dart';
import 'assets_page.dart';
import 'empty_page.dart';
import 'home_page.dart';
import 'markets_page.dart';
import 'trade_page.dart';

class ShellPage extends StatefulWidget {
  const ShellPage({super.key});
  @override
  State<ShellPage> createState() => _ShellPageState();
}

class _ShellPageState extends State<ShellPage> {
  int index = 0;

  static const pages = [
    HomePage(),
    MarketsPage(),
    TradePage(),
    EmptyPage('Futures'),
    AssetsPage(),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(child: IndexedStack(index: index, children: pages)),
        bottomNavigationBar: _BottomBar(
          index: index,
          onTap: (i) => setState(() => index = i),
        ),
      );
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.index, required this.onTap});

  final int index;
  final ValueChanged<int> onTap;

  static const _background = Color(0xFF1E252F);
  static const _accent = Color(0xFFF0B90B);
  static const _muted = Color(0xFF7D8694);

  // A null icon falls back to the standard home icon.
  static const _tabs = [
    (label: 'Home', icon: 'assets/icons/home.webp'),
    (label: 'Markets', icon: 'assets/icons/nav_markets.png'),
    (label: 'Trade', icon: 'assets/icons/nav_trade.png'),
    (label: 'Futures', icon: 'assets/icons/nav_futures.png'),
    (label: 'Assets', icon: 'assets/icons/nav_assets.png'),
  ];

  @override
  Widget build(BuildContext context) => Material(
        color: _background,
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 56,
            child: Row(
              children: [
                for (final (i, tab) in _tabs.indexed)
                  Expanded(
                    child: Semantics(
                      button: true,
                      selected: i == index,
                      child: InkResponse(
                        onTap: () => onTap(i),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 22,
                              child: tab.icon == null
                                  ? Icon(
                                      Icons.home_rounded,
                                      size: 22,
                                      color: i == index ? _accent : _muted,
                                    )
                                  : Image.asset(
                                      tab.icon!,
                                      color: i == index ? _accent : _muted,
                                    ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              tab.label,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: i == index ? Colors.white : _muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
}