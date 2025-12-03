import 'package:flutter/material.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Image.asset(
              'assets/images/logo_uisrael.png', 
              height: 180, // Ajusta el tamaño
              
              errorBuilder: (context, error, stackTrace) {
                return const Column(
                  children: [
                    Icon(Icons.error, color: Colors.red, size: 50),
                    Text("No se encontró la imagen en assets/images/"),
                  ],
                );
              },
            ),
            const SizedBox(height: 20),
            const Text(
              'Universidad Israel',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.blue)
              ),
              child: const Column(
                children: [
                  Text('Estudiante:', style: TextStyle(color: Colors.grey)),
                  Text(
                    'Alvaro Galeas', // Requisito: Nombre del estudiante
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/login'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15)
              ),
              child: const Text('INGRESAR AL SISTEMA'),
            )
          ],
        ),
      ),
    );
  }
}
