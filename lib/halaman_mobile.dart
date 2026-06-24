import 'package:flutter/material.dart';

class MusikModel {
  String judulLagu;
  String penyanyi;
  MusikModel({required this.judulLagu, required this.penyanyi});
}

final List<MusikModel> _listMusik = [];

class HalamanMobile extends StatefulWidget {
  const HalamanMobile({super.key});

  @override
  State<HalamanMobile> createState() => _HalamanMobileState();
}

class _HalamanMobileState extends State<HalamanMobile> {
  final TextEditingController _judulController = TextEditingController();
  final TextEditingController _penyanyiController = TextEditingController();

  void _showFormMusik({MusikModel? musik, int? index}) {
    if (musik != null) {
      _judulController.text = musik.judulLagu;
      _penyanyiController.text = musik.penyanyi;
    } else {
      _judulController.clear();
      _penyanyiController.clear();
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(musik == null ? 'Tambah Musik' : 'Edit Musik'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _judulController,
              decoration: const InputDecoration(labelText: 'Judul Lagu'),
            ),
            TextField(
              controller: _penyanyiController,
              decoration: const InputDecoration(labelText: 'Penyanyi'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              if (_judulController.text.isNotEmpty && _penyanyiController.text.isNotEmpty) {
                setState(() {
                  if (musik == null) {
                    _listMusik.add(MusikModel(judulLagu: _judulController.text, penyanyi: _penyanyiController.text));
                  } else {
                    _listMusik[index!] = MusikModel(judulLagu: _judulController.text, penyanyi: _penyanyiController.text);
                  }
                });
                Navigator.pop(context);
              }
            },
            child: Text(musik == null ? 'Simpan' : 'Update'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Musik')),
      body: _listMusik.isEmpty
          ? const Center(child: Text('Belum ada data musik.'))
          : ListView.builder(
              itemCount: _listMusik.length,
              itemBuilder: (context, index) {
                final item = _listMusik[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: const Icon(Icons.music_note),
                    title: Text(item.judulLagu),
                    subtitle: Text(item.penyanyi),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(icon: const Icon(Icons.edit, color: Colors.blue), onPressed: () => _showFormMusik(musik: item, index: index)),
                        IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => setState(() => _listMusik.removeAt(index))),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFormMusik(),
        child: const Icon(Icons.queue_music),
      ),
    );
  }

  @override
  void dispose() {
    _judulController.dispose();
    _penyanyiController.dispose();
    super.dispose();
  }
}
