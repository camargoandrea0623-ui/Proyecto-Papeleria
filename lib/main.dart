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
      theme: ThemeData(colorSchemeSeed: Colors.pink, useMaterial3: true),
      home: const InicioPage(),
    );
  }
}

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Papelería'), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 75,
                backgroundColor: Colors.pink.shade50,
                backgroundImage: const AssetImage('assets/papeleria.png'),
              ),
              const SizedBox(height: 25),
              const Text(
                'Bienvenido a nuestra Papelería',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              const Text(
                'Nuestra aplicación permite gestionar productos, '
                'inventarios, ventas y clientes de manera organizada '
                'y eficiente.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 17),
              ),
              const SizedBox(height: 30),
              FilledButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const MenuPage()),
                  );
                },
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Ingresar al menú'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final modulos = [
      {
        'titulo': 'Productos',
        'descripcion': 'Registrar y consultar productos',
        'icono': Icons.inventory_2,
        'campo': 'Nombre del producto',
        'numerico': false,
      },
      {
        'titulo': 'Inventario',
        'descripcion': 'Controlar las cantidades disponibles',
        'icono': Icons.warehouse,
        'campo': 'Nombre del producto',
        'numerico': false,
      },
      {
        'titulo': 'Ventas',
        'descripcion': 'Registrar las ventas realizadas',
        'icono': Icons.point_of_sale,
        'campo': 'Nombre del cliente',
        'numerico': false,
      },
      {
        'titulo': 'Clientes',
        'descripcion': 'Registrar y consultar clientes',
        'icono': Icons.people,
        'campo': 'Nombre del cliente',
        'numerico': false,
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Menú principal'), centerTitle: true),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: modulos.length,
        itemBuilder: (context, index) {
          final modulo = modulos[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Icon(
                modulo['icono'] as IconData,
                size: 35,
                color: Colors.pink,
              ),
              title: Text(
                modulo['titulo'] as String,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(modulo['descripcion'] as String),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ModuloPage(
                      titulo: modulo['titulo'] as String,
                      campo: modulo['campo'] as String,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class ModuloPage extends StatefulWidget {
  final String titulo;
  final String campo;

  const ModuloPage({super.key, required this.titulo, required this.campo});

  @override
  State<ModuloPage> createState() => _ModuloPageState();
}

class _ModuloPageState extends State<ModuloPage> {
  final List<String> registros = [];

  void agregarRegistro() {
    final formularioKey = GlobalKey<FormState>();

    String nombre = '';
    String cantidad = '';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('Registrar en ${widget.titulo}'),
          content: Form(
            key: formularioKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    labelText: widget.campo,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    nombre = value;
                  },
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Este campo es obligatorio';
                    }
                    if (value.trim().length < 3) {
                      return 'Ingrese al menos 3 caracteres';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Cantidad o valor numérico',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    cantidad = value;
                  },
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Ingrese un valor';
                    }
                    final numero = int.tryParse(value.trim());
                    if (numero == null || numero <= 0) {
                      return 'Ingrese un número entero mayor que cero';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () {
                if (formularioKey.currentState!.validate()) {
                  setState(() {
                    registros.add('${nombre.trim()} - ${cantidad.trim()}');
                  });

                  Navigator.pop(dialogContext);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Registro guardado correctamente'),
                    ),
                  );
                }
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.titulo), centerTitle: true),
      body: registros.isEmpty
          ? const Center(
              child: Text(
                'No hay registros todavía',
                style: TextStyle(fontSize: 17),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: registros.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),
                    title: Text(registros[index]),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: agregarRegistro,
        icon: const Icon(Icons.add),
        label: const Text('Agregar'),
      ),
    );
  }
}
