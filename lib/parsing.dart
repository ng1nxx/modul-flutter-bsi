import 'package:flutter/material.dart';
import 'package:flutter_application_learn_1/card_widget.dart';
import 'package:flutter_application_learn_1/halaman_kedua.dart';
import 'package:flutter_application_learn_1/halaman_pengenalan_flutter.dart';
import 'package:flutter_application_learn_1/halaman_parsing.dart';
import 'package:flutter_application_learn_1/halaman_mobile.dart';

class Parsing extends StatelessWidget {
  const Parsing({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menu Utama")),
      body: Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HalamanKedua()),
              );
            },
            child: const CardWidget(icon: Icons.person, judul: "Profile"),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HalamanPengenalanFlutter()),
              );
            },
            child: const CardWidget(icon: Icons.location_on, judul: "Alamat"),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HalamanParsing()),
              );
            },
            child: const CardWidget(icon: Icons.star, judul: "Hobby"),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HalamanMobile()),
              );
            },
            child: const CardWidget(icon: Icons.music_note, judul: "Musik"),
          ),
        ],
      ),
    );
  }
}