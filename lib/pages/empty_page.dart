import 'package:flutter/material.dart';

class EmptyPage extends StatelessWidget {
  const EmptyPage(this.title, {super.key});
  final String title;
  @override
  Widget build(BuildContext context) =>
      Scaffold(appBar: AppBar(title: Text(title)));
}
