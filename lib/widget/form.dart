import 'package:flutter/material.dart';

class TesForm extends StatefulWidget {
  const TesForm({super.key});

  @override
  State<TesForm> createState() => _TesFormState();
}

class _TesFormState extends State<TesForm> {

  final TextEditingController _namaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Latihan membuat form sederhana",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blue[800],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            TextField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: "Masukkan nama anda",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[600],
                padding: const EdgeInsets.symmetric(
                    horizontal: 40, vertical: 16),
              ),
              onPressed: () {
                String nama = _namaController.text.trim();
                if (nama.isEmpty) {
                  nama = "(belum diisi)";
                }

                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text("Informasi"),
                      content: Text("Nama anda adalah $nama"),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text("OK"),
                        ),
                      ],
                    );
                  },
                );
              },
              child: const Text(
                "Tampilkan Nama",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
