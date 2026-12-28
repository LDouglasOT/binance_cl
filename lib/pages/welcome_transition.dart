import 'package:flutter/material.dart';

const brandName = 'YOUR BRAND'; // put your app's name here

/// Slides a welcome screen up, calls [onCovered] while it hides the page,
/// then fades it away to reveal the new view.
void showWelcome(BuildContext context, {required bool wallet, required VoidCallback onCovered}) {
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _Welcome(wallet: wallet, onCovered: onCovered, onDone: () => entry.remove()),
  );
  Overlay.of(context, rootOverlay: true).insert(entry);
}

class _Welcome extends StatefulWidget {
  const _Welcome({required this.wallet, required this.onCovered, required this.onDone});
  final bool wallet;
  final VoidCallback onCovered, onDone;
  @override
  State<_Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<_Welcome> with TickerProviderStateMixin {
  late final _slide = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 500));
  late final _fade = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 450), value: 1);

  @override
  void initState() {
    super.initState();
    _run();
  }

  Future<void> _run() async {
    await _slide.forward();
    if (!mounted) return;
    widget.onCovered();
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    await _fade.reverse();
    if (mounted) widget.onDone();
  }

  @override
  void dispose() {
    _slide.dispose();
    _fade.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
        opacity: CurvedAnimation(parent: _fade, curve: Curves.easeInOut),
        child: SlideTransition(
          position: Tween(begin: const Offset(0, 1), end: Offset.zero)
              .animate(CurvedAnimation(parent: _slide, curve: Curves.easeInOutCubic)),
          child: Material(
            color: Color(0xFF1E252F),
            child: Align(
              alignment: Alignment(-1, -.15),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Welcome to',
                        style: TextStyle(fontSize: 15, color: Color(0xFFEAECEF))),
                    SizedBox(height: 18),
            Row(children: [
              Image.asset('assets/icons/home.webp', width: 44),
              SizedBox(width: 10),
              Flexible(
                child: Text.rich(TextSpan(children: [
                  TextSpan(text: 'Binance',
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: 1, color: Color(0xFFF0B90B))),
                  if (widget.wallet)
                    TextSpan(text: ' Wallet',
                        style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: 1, color: Colors.white)),
                ])),
              ),
            ]),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}