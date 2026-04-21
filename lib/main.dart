import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_application_1/pages/edit_name_page.dart';
import 'firebase_options.dart';


import 'package:flutter_application_1/pages/add_name_page.dart';
import 'package:flutter_application_1/pages/home_page.dart';

void main() async {
  // Asegura que los widgets de Flutter estén listos
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Intentamos inicializar solo si no hay apps activas
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
  } catch (e) {
    // Si da el error de "duplicate-app", Flutter entrará aquí y 
    // simplemente imprimirá un mensaje en consola en lugar de detener la app
    debugPrint("Firebase ya estaba inicializado: $e");
  }

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      initialRoute: '/',
      routes: {
        '/': (context) => const Home(),
        '/add': (context) => const AddNamePage(),
        '/edit': (context) => const EditNamePage(),
      },
    );
  }
}