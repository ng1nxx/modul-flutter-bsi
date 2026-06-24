import 'package:flutter/material.dart';

class ColumnWidget extends StatelessWidget {
  const ColumnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Widget Column"),
      ),
      body: Center( // Membuat seluruh konten berada di tengah layar
  child: Container(
    // Ini seperti 'border-2 border-blue-500 p-4' di Tailwind
    padding: const EdgeInsets.all(16.0),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.blue, width: 2),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min, // Agar Container menciut mengikuti isi teks (h-fit)
      crossAxisAlignment: CrossAxisAlignment.start, // Teks rata kiri di dalam box
      children: const [
        Text('Baris 1', style: TextStyle(fontSize: 18)),
        Text('Baris 2', style: TextStyle(fontSize: 18)),
        Text('Baris 3', style: TextStyle(fontSize: 18)),
        Text('Baris 4', style: TextStyle(fontSize: 18)),
      ],
    ),
  ),
)
    );
  }
}