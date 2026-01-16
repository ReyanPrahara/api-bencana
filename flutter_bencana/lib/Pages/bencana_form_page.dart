import 'package:flutter/material.dart';
import '../models/bencana.dart';
import '../services/bencana_service.dart';

class BencanaFormPage extends StatefulWidget {
  final Bencana? bencana;
  const BencanaFormPage({super.key, this.bencana});

  @override
  State<BencanaFormPage> createState() => _BencanaFormPageState();
}

class _BencanaFormPageState extends State<BencanaFormPage> {
  final _formKey = GlobalKey<FormState>();
  final service = BencanaService();

  late TextEditingController namaCtrl;
  late TextEditingController lokasiCtrl;
  late TextEditingController tanggalCtrl;
  late TextEditingController deskripsiCtrl;

  @override
  void initState() {
    super.initState();
    namaCtrl = TextEditingController(text: widget.bencana?.namaBencana ?? '');
    lokasiCtrl = TextEditingController(text: widget.bencana?.lokasi ?? '');
    tanggalCtrl = TextEditingController(text: widget.bencana?.tanggal ?? '');
    deskripsiCtrl =
        TextEditingController(text: widget.bencana?.deskripsi ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Bencana')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: namaCtrl,
                decoration: const InputDecoration(labelText: 'Nama Bencana'),
                validator: (v) => v!.isEmpty ? 'Tidak boleh kosong' : null,
              ),
              TextFormField(
                controller: lokasiCtrl,
                decoration: const InputDecoration(labelText: 'Lokasi'),
                validator: (v) => v!.isEmpty ? 'Tidak boleh kosong' : null,
              ),
              TextFormField(
                controller: tanggalCtrl,
                decoration:
                    const InputDecoration(labelText: 'Tanggal (YYYY-MM-DD)'),
                validator: (v) => v!.isEmpty ? 'Tidak boleh kosong' : null,
              ),
              TextFormField(
                controller: deskripsiCtrl,
                decoration: const InputDecoration(labelText: 'Deskripsi'),
                validator: (v) => v!.isEmpty ? 'Tidak boleh kosong' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;

                  final data = {
                    'nama_bencana': namaCtrl.text,
                    'lokasi': lokasiCtrl.text,
                    'tanggal': tanggalCtrl.text,
                    'deskripsi': deskripsiCtrl.text,
                  };

                  if (widget.bencana == null) {
                    await service.createBencana(data);
                  } else {
                    await service.updateBencana(widget.bencana!.id, data);
                  }

                  Navigator.pop(context);
                },
                child: const Text('Simpan'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
