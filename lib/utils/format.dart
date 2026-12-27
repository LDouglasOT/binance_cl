String money(double v) {
  final p = v.toStringAsFixed(2).split('.');
  final whole = p[0].replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');
  return '$whole.${p[1]}';
}

String percent(double v) => '${v >= 0 ? '+' : ''}${v.toStringAsFixed(2)}%';
