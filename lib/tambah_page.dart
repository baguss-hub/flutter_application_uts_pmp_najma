import 'package:flutter/material.dart';

class TambahPage extends StatefulWidget {
  @override
  _TambahPageState createState() => _TambahPageState();
}

class _TambahPageState extends State<TambahPage> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(title: Text("Tambah Aktivitas")),
      body: Padding(
        padding: EdgeInsets.all(width * 0.05),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: "Nama Aktivitas",
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.all(width * 0.04),
              ),
            ),

            SizedBox(height: width * 0.05),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: Text("Simpan"),
                onPressed: () {
                  Navigator.pop(context, controller.text);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
