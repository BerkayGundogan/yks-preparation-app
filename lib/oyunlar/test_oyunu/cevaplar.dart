import 'package:flutter/material.dart';

class CevapWidget extends StatelessWidget {
  final String cevapYazisi;
  final VoidCallback onTap;

  const CevapWidget(
      {super.key, required this.cevapYazisi, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueAccent,
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Text(
          cevapYazisi,
          style: const TextStyle(fontSize: 16,color: Colors.white),
        ),
      ),
    );
  }
}
