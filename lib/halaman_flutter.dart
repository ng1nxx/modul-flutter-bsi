import 'package:flutter/material.dart';
import 'package:flutter_application_learn_1/card_widget.dart';

class HalamanFlutter extends StatelessWidget {
  const HalamanFlutter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengenalan Flutter')),
      body: const Center(
        child: CardWidget(icon: Icons.ad_units, judul: 'Pengenalan Flutter'),
      ),
    );
  }
}
