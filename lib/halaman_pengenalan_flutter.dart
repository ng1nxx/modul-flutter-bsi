import 'package:flutter/material.dart';

class AlamatModel {
  String jalan;
  String kota;
  AlamatModel({required this.jalan, required this.kota});
}

final List<AlamatModel> _listAlamat = [];

class HalamanPengenalanFlutter extends StatefulWidget {
  const HalamanPengenalanFlutter({super.key});

  @override
  State<HalamanPengenalanFlutter> createState() => _HalamanPengenalanFlutterState();
}

class _HalamanPengenalanFlutterState extends State<HalamanPengenalanFlutter> {
  final TextEditingController _jalanController = TextEditingController();
  final TextEditingController _kotaController = TextEditingController();

  void _showFormAlamat({AlamatModel? alamat, int? index}) {
    if (alamat != null) {
      _jalanController.text = alamat.jalan;
      _kotaController.text = alamat.kota;
    } else {
      _jalanController.clear();
      _kotaController.clear();
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(alamat == null ? 'Tambah Alamat' : 'Edit Alamat'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _jalanController,
              decoration: const InputDecoration(labelText: 'Nama Jalan'),
            ),
            TextField(
              controller: _kotaController,
              decoration: const InputDecoration(labelText: 'Kota'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              if (_jalanController.text.isNotEmpty && _kotaController.text.isNotEmpty) {
                setState(() {
                  if (alamat == null) {
                    _listAlamat.add(AlamatModel(jalan: _jalanController.text, kota: _kotaController.text));
                  } else {
                    _listAlamat[index!] = AlamatModel(jalan: _jalanController.text, kota: _kotaController.text);
                  }
                });
                Navigator.pop(context);
              }
            },
            child: Text(alamat == null ? 'Simpan' : 'Update'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Alamat')),
      body: _listAlamat.isEmpty
          ? const Center(child: Text('Belum ada data alamat.'))
          : ListView.builder(
              itemCount: _listAlamat.length,
              itemBuilder: (context, index) {
                final item = _listAlamat[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: const Icon(Icons.home),
                    title: Text(item.jalan),
                    subtitle: Text(item.kota),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(icon: const Icon(Icons.edit, color: Colors.blue), onPressed: () => _showFormAlamat(alamat: item, index: index)),
                        IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => setState(() => _listAlamat.removeAt(index))),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFormAlamat(),
        child: const Icon(Icons.add_location),
      ),
    );
  }

  @override
  void dispose() {
    _jalanController.dispose();
    _kotaController.dispose();
    super.dispose();
  }
}
