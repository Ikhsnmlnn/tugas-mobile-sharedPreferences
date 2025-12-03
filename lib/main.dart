import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:t8/model/NamaProvider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(create: (context) => NamaProvider(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _namaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final namaProvider = Provider.of<NamaProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Daftar Wasta",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blue[200],
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _namaController,
              decoration: InputDecoration(
                labelText: 'Wasta Anjeun',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_namaController.text.isNotEmpty) {
                  namaProvider.tambahNama(_namaController.text);
                  _namaController.clear();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // warna tombol
                foregroundColor: Colors.white, // warna teks tombol
                padding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
              child: Text('Tambah Wasta'),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: namaProvider.daftarNama.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.blue[50],
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: ListTile(
                      title: Text(namaProvider.daftarNama[index]),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.delete_outline,
                          color: Colors.blue[900],
                        ),
                        onPressed: () {
                          namaProvider.hapusNama(index);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
