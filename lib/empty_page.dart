import 'package:flutter/material.dart';

class EmptyPage extends StatelessWidget {
  final String title;

  EmptyPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text('This is the $title page'),
      ),
    );
  }
}
