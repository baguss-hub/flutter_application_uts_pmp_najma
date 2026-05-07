import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String namaAktivitas;
  DetailPage({required this.namaAktivitas});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(title: Text("Detail Aktivitas")),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(width * 0.05),
          child: Card(
            elevation: 5,
            child: Padding(
              padding: EdgeInsets.all(width * 0.05),
              child: Text(
                namaAktivitas,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
