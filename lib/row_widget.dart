import 'package:flutter/material.dart';

class RowWidget extends StatelessWidget {
  const RowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Widget Row"),
      ),
      body: const Row(
        children: [
          Text("Baris 1"),
          Text("Baris 2"),
          Text("Baris 3"),
          Text("Baris 4")
        ],
      ),
    );
  }
}