import 'package:flutter/material.dart';
import '../models/bencana.dart';
import '../services/bencana_service.dart';
import 'bencana_form_page.dart';

class BencanaListPage extends StatefulWidget {
  const BencanaListPage({super.key});

  @override
  State<BencanaListPage> createState() => _BencanaListPageState();
}

class _BencanaListPageState extends State<BencanaListPage> {
  final BencanaService service = BencanaService();
  late Future<List<Bencana>> futureBencana;

  @override
  void initState() {
    super.initState();
    futureBencana = service.getBencana();
  }

  void refresh() {
    setState(() {
      futureBencana = service.getBencana();
    });
  }

  void showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Bencana Alam')),
      body: FutureBuilder<List<Bencana>>(
        future: futureBencana,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView(
              children: snapshot.data!.map((b) {
                return Card(
                  child: ListTile(
                    title: Text(b.namaBencana),
                    subtitle: Text('${b.lokasi} • ${b.tanggal}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await service.deleteBencana(b.id);
                        showMessage('Data berhasil dihapus');
                        refresh();
                      },
                    ),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BencanaFormPage(bencana: b),
                        ),
                      );
                      refresh();
                    },
                  ),
                );
              }).toList(),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const BencanaFormPage()),
          );
          refresh();
        },
      ),
    );
  }
}
