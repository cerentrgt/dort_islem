import 'package:dort_islem/screens/homePage/MyHomePage/homePage/myHome.dart';
import 'package:dort_islem/service/Records.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await records.load();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Minik Matematik',
      debugShowCheckedModeBanner: false,
      // Ekranlar Material 2 renklerine göre tasarlandı.
      theme: ThemeData(useMaterial3: false),
      home: const myHome(),
    );
  }
}
