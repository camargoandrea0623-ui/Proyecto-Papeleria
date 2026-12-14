import 'package:flutter/material.dart';

void main() {
  runApp(const PapeleriaApp());
}

class PapeleriaApp extends StatelessWidget {
  const PapeleriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Papelería',
      home: Scaffold(
        appBar: AppBar(title: const Text('Papelería'), centerTitle: true),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage('assets/papeleria.png'),
              ),

              const SizedBox(height: 25),

              const Text(
                'Bienvenido a nuestra Papelería',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 15),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  'Nuestra aplicación permite gestionar productos, '
                  'inventarios, ventas y clientes de manera organizada '
                  'y eficiente.',
                  style: TextStyle(fontSize: 17),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.arrow_forward),
        ),
      ),
    );
  }
}
