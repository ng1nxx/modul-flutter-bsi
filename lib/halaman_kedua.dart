import 'package:flutter/material.dart';

class Mahasiswa {
  String nama;
  String nim;

  Mahasiswa({required this.nama, required this.nim});
}

class HalamanKedua extends StatefulWidget {
  const HalamanKedua({super.key});

  @override
  State<HalamanKedua> createState() => _HalamanKeduaState();
}

// List dipindahkan ke sini agar data tersimpan di memori 
// selama aplikasi berjalan (tidak hilang saat back)
final List<Mahasiswa> _listMahasiswa = [];

class _HalamanKeduaState extends State<HalamanKedua> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _nimController = TextEditingController();

  void _showFormMahasiswa({Mahasiswa? mahasiswa, int? index}) {
    if (mahasiswa != null) {
      _namaController.text = mahasiswa.nama;
      _nimController.text = mahasiswa.nim;
    } else {
      _namaController.clear();
      _nimController.clear();
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(mahasiswa == null ? 'Tambah Mahasiswa' : 'Edit Mahasiswa'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(labelText: 'Nama Lengkap'),
            ),
            TextField(
              controller: _nimController,
              decoration: const InputDecoration(labelText: 'NIM'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_namaController.text.isNotEmpty && _nimController.text.isNotEmpty) {
                setState(() {
                  if (mahasiswa == null) {
                    _listMahasiswa.add(Mahasiswa(
                      nama: _namaController.text,
                      nim: _nimController.text,
                    ));
                  } else {
                    _listMahasiswa[index!] = Mahasiswa(
                      nama: _namaController.text,
                      nim: _nimController.text,
                    );
                  }
                });
                Navigator.pop(context);
              }
            },
            child: Text(mahasiswa == null ? 'Simpan' : 'Update'),
          ),
        ],
      ),
    );
  }

  void _deleteMahasiswa(int index) {
    setState(() {
      _listMahasiswa.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Mahasiswa"),
      ),
      body: _listMahasiswa.isEmpty
          ? const Center(
              child: Text('Data Mahasiswa kosong.'),
            )
          : ListView.builder(
              itemCount: _listMahasiswa.length,
              itemBuilder: (context, index) {
                final mhs = _listMahasiswa[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(mhs.nama[0].toUpperCase()),
                    ),
                    title: Text(mhs.nama),
                    subtitle: Text("NIM: ${mhs.nim}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _showFormMahasiswa(mahasiswa: mhs, index: index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteMahasiswa(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFormMahasiswa(),
        tooltip: 'Tambah Data',
        child: const Icon(Icons.person_add),
      ),
    );
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    super.dispose();
  }
}