import 'package:flutter/material.dart';
import 'login_page.dart';
import 'dashboard_page.dart';
import 'tambah_page.dart';
import 'detail_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // ini text theme
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontSize: 16),
          titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        // button gacor
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),

      routes: {
        '/': (context) => Loginpage(),
        '/dashboard': (context) => DashboardPage(),
        '/tambahAktivitas': (context) => TambahPage(),
        '/detailAktivitas': (context) => DetailPage(
          namaAktivitas: ModalRoute.of(context)!.settings.arguments as String,
        ),
      },
    );
  }
}
