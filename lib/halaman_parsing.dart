import 'package:flutter/material.dart';

class HobbyModel {
  String namaHobby;
  String tingkat;
  HobbyModel({required this.namaHobby, required this.tingkat});
}

final List<HobbyModel> _listHobby = [];

class HalamanParsing extends StatefulWidget {
  const HalamanParsing({super.key});

  @override
  State<HalamanParsing> createState() => _HalamanParsingState();
}

class _HalamanParsingState extends State<HalamanParsing> {
  final TextEditingController _hobbyController = TextEditingController();
  final TextEditingController _tingkatController = TextEditingController();

  void _showFormHobby({HobbyModel? hobby, int? index}) {
    if (hobby != null) {
      _hobbyController.text = hobby.namaHobby;
      _tingkatController.text = hobby.tingkat;
    } else {
      _hobbyController.clear();
      _tingkatController.clear();
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(hobby == null ? 'Tambah Hobby' : 'Edit Hobby'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _hobbyController,
              decoration: const InputDecoration(labelText: 'Nama Hobby'),
            ),
            TextField(
              controller: _tingkatController,
              decoration: const InputDecoration(labelText: 'Keterangan/Level'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              if (_hobbyController.text.isNotEmpty && _tingkatController.text.isNotEmpty) {
                setState(() {
                  if (hobby == null) {
                    _listHobby.add(HobbyModel(namaHobby: _hobbyController.text, tingkat: _tingkatController.text));
                  } else {
                    _listHobby[index!] = HobbyModel(namaHobby: _hobbyController.text, tingkat: _tingkatController.text);
                  }
                });
                Navigator.pop(context);
              }
            },
            child: Text(hobby == null ? 'Simpan' : 'Update'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Hobby')),
      body: _listHobby.isEmpty
          ? const Center(child: Text('Belum ada data hobby.'))
          : ListView.builder(
              itemCount: _listHobby.length,
              itemBuilder: (context, index) {
                final item = _listHobby[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: const Icon(Icons.star),
                    title: Text(item.namaHobby),
                    subtitle: Text(item.tingkat),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(icon: const Icon(Icons.edit, color: Colors.blue), onPressed: () => _showFormHobby(hobby: item, index: index)),
                        IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => setState(() => _listHobby.removeAt(index))),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFormHobby(),
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void dispose() {
    _hobbyController.dispose();
    _tingkatController.dispose();
    super.dispose();
  }
}
