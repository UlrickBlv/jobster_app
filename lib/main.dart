import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'models/application.dart';
import 'models/candidatures.dart'; // 👍 contient le 'part candidatures.g.dart'

import 'pages/home_page.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  //await Hive.deleteBoxFromDisk('applications');
  Hive.registerAdapter(ApplicationAdapter());
  Hive.registerAdapter(StatutCandidatureAdapter());
  

  await Hive.openBox<Application>('applications');


  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jobster',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const HomePage(),
    );
  }
}