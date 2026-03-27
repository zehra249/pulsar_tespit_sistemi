import 'package:flutter/material.dart';
import 'ekranlar/kurtarma_merkezi.dart';

void main() {
  runApp(const PulsarUygulamasi());
}

class PulsarUygulamasi extends StatelessWidget {
  const PulsarUygulamasi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const KurtarmaMerkezi(),
    );
  }
}