import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget {
  const ActionButton(this.icon, this.label, {super.key});
  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) => Column(children: [
        IconButton.filledTonal(
            onPressed: () {}, icon: Icon(icon), tooltip: label),
        Text(label, style: const TextStyle(fontSize: 12)),
      ]);
}
