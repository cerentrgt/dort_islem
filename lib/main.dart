import 'package:dort_islem/screens/homePage/MyHomePage/homePage/myHome.dart';
import 'package:dort_islem/service/Records.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/language.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await language.load();
  await records.load();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return LanguageScope(
        builder: (context) => MaterialApp(
              title: 'Minik Matematik',
              locale: language.current.locale,
              supportedLocales: [for (final l in AppLanguage.values) l.locale],
              localizationsDelegates: GlobalMaterialLocalizations.delegates,
              debugShowCheckedModeBanner: false,
              // Ekranlar Material 2 renklerine göre tasarlandı.
              theme: ThemeData(useMaterial3: false),
              home: const myHome(),
            ));
  }
}
