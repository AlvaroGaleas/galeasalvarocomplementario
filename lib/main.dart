import 'package:flutter/material.dart';
import 'screens/inicio_screen.dart';
import 'screens/login_screen.dart';
import 'screens/registro_screen.dart';
import 'screens/listado_screen.dart';
import 'screens/sensores_screen.dart';

void main() {
  runApp(const GaleasAlvaroComplementarioApp());
}

class GaleasAlvaroComplementarioApp extends StatelessWidget {
  const GaleasAlvaroComplementarioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Galeas Alvaro Complementario',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // Ruta inicial
      initialRoute: '/inicio',
      // Definición de rutas
      routes: {
        '/inicio': (context) => const InicioScreen(),
        '/login': (context) => const LoginScreen(),
        '/registro': (context) => const RegistroScreen(),
        '/listado': (context) => const ListadoScreen(),
        '/sensores': (context) => const SensoresScreen(),
      },
    );
  }
}