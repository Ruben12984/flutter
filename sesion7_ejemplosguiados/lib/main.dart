import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: InicioPage(),
    );
  }
}

class Dispositivo {
  final String nombre;
  final String tipo;
  final double precio;

  const Dispositivo({
    required this.nombre,
    required this.tipo,
    required this.precio,
  });
}

class InicioPage extends StatefulWidget {
  const InicioPage({super.key});

  @override
  State<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  Dispositivo? dispositivo = const Dispositivo(
    nombre: 'Pixel 9',
    tipo: 'Móvil',
    precio: 899.0,
  );
  String mensaje = '';

  final nombreController = TextEditingController();
  final tipoController = TextEditingController();
  final precioController = TextEditingController();

  void elegirDispositivo() {
    Navigator.push<Dispositivo>(
      context,
      MaterialPageRoute(builder: (context) => const SelectorPage()),
    ).then((resultado) {
      if (mounted && resultado != null) {
        setState(() {
          dispositivo = resultado;
          mensaje = 'Dispositivo seleccionado';
        });
      }
    });
  }

  void gestionarMenuGeneral(String opcion) {
    if (opcion == 'ajustes') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AjustesPage()),
      );
    }

    if (opcion == 'acerca') {
      showDialog(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Acerca de'),
            content: const Text('Ejemplo de navegación y menús en Flutter.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text('Cerrar'),
              ),
            ],
          );
        },
      );
    }
  }

  void gestionarMenuDispositivo(String opcion) {
    if (opcion == 'editar') {
      editarDispositivo();
    }
    if (opcion == 'eliminar') {
      confirmarEliminar();
    }
  }

  void editarDispositivo() {
    final actual = dispositivo;
    if (actual == null) return;

    nombreController.text = actual.nombre;
    tipoController.text = actual.tipo;
    precioController.text = actual.precio.toString();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Editar dispositivo'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nombreController,
                  decoration: const InputDecoration(labelText: 'Nombre'),
                ),
                TextField(
                  controller: tipoController,
                  decoration: const InputDecoration(labelText: 'Tipo'),
                ),
                TextField(
                  controller: precioController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(labelText: 'Precio'),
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
            TextButton(
              onPressed: () {
                setState(() {
                  dispositivo = Dispositivo(
                    nombre: nombreController.text,
                    tipo: tipoController.text,
                    precio:
                        double.tryParse(precioController.text) ?? actual.precio,
                  );
                  mensaje = 'Dispositivo modificado';
                });
                Navigator.pop(dialogContext);
              },

              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  void confirmarEliminar() {
    if (dispositivo == null) return;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Eliminar'),
          content: const Text('¿Quieres eliminar este dispositivo?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  dispositivo = null;
                  mensaje = 'Dispositivo eliminado';
                });
                Navigator.pop(dialogContext);
              },
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );
  }

  Widget construirContenido() {
    final actual = dispositivo;
    Widget contenido;
    if (actual != null) {
      contenido = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.devices, size: 42),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      actual.nombre,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(actual.tipo),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                onSelected: gestionarMenuDispositivo,
                itemBuilder: (context) => [
                  const PopupMenuItem(value: 'editar', child: Text('Editar')),
                  const PopupMenuItem(
                    value: 'eliminar',
                    child: Text('Eliminar'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text('Precio: ${actual.precio.toStringAsFixed(2)} €'),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetallePage(dispositivo: actual),
                ),
              );
            },
            child: const Text('Ver detalle'),
          ),
        ],
      );
    } else {
      contenido = const Text('No hay ningún dispositivo seleccionado.');
    }
    return contenido;
  }

  @override
  void dispose() {
    nombreController.dispose();
    tipoController.dispose();
    precioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi dispositivo'),
        actions: [
          PopupMenuButton<String>(
            onSelected: gestionarMenuGeneral,
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'ajustes', child: Text('Ajustes')),
              const PopupMenuItem(value: 'acerca', child: Text('Acerca de')),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(mensaje, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            construirContenido(),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: elegirDispositivo,
              child: const Text('Elegir dispositivo'),
            ),
          ],
        ),
      ),
    );
  }
}

//pantalla ver dentalle
class DetallePage extends StatelessWidget {
  final Dispositivo dispositivo;

  const DetallePage({super.key, required this.dispositivo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              dispositivo.nombre,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text('Tipo: ${dispositivo.tipo}'),
            Text('Precio: ${dispositivo.precio.toStringAsFixed(2)} €'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Volver'),
            ),
          ],
        ),
      ),
    );
  }
}

class SelectorPage extends StatelessWidget {
  const SelectorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Elegir dispositivo')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  const Dispositivo(
                    nombre: 'Pixel 9',
                    tipo: 'Móvil',
                    precio: 899.0,
                  ),
                );
              },
              child: const Text('Pixel 9'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  const Dispositivo(
                    nombre: 'Galaxy Tab',
                    tipo: 'Tablet',
                    precio: 649.0,
                  ),
                );
              },
              child: const Text('Galaxy Tab'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  const Dispositivo(
                    nombre: 'ThinkPad',
                    tipo: 'Portátil',
                    precio: 1199.0,
                  ),
                );
              },
              child: const Text('ThinkPad'),
            ),
          ],
        ),
      ),
    );
  }
}

class AjustesPage extends StatefulWidget {
  const AjustesPage({super.key});

  @override
  State<AjustesPage> createState() => _AjustesPageState();
}

class _AjustesPageState extends State<AjustesPage> {
  bool notificaciones = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            const Expanded(child: Text('Notificaciones')),
            Switch(
              value: notificaciones,
              onChanged: (valor) {
                setState(() {
                  notificaciones = valor;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
