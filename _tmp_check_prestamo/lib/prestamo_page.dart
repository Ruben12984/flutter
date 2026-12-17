import 'package:flutter/material.dart';
import 'libros_repository.dart';

class PrestamoPage extends StatefulWidget {
  const PrestamoPage({super.key});

  @override
  State<PrestamoPage> createState() => _PrestamoPageState();
}

class _PrestamoPageState extends State<PrestamoPage> {
  static const int maxLibros = 3;
  final repositorio = LibrosRepository();
  String busqueda = '';

  void mostrarAviso(String mensaje) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Aviso'),
          content: Text(mensaje),
          actions: [
            TextButton(
              onPressed: () { Navigator.pop(context); },
              child: const Text('Aceptar'),
            ),
          ],
        );
      },
    );
  }

  void solicitarPrestamo() {
    final seleccionados = repositorio.obtenerSeleccionados();

    if (seleccionados.isEmpty) {
      mostrarAviso('Debes seleccionar al menos un libro.');
    } else if (seleccionados.length > maxLibros) {
      mostrarAviso('Solo puedes llevarte $maxLibros libros como máximo.');
    } else {
      final listaTitulos = seleccionados
          .map((libro) => '• ${libro.titulo}')
          .join('\n');

      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Confirmar préstamo'),
            content: Text(
              'Vas a solicitar ${seleccionados.length} libros:\n\n$listaTitulos',
            ),
            actions: [
              TextButton(
                onPressed: () { Navigator.pop(context); },
                child: const Text('Cancelar'),
              ),
              TextButton(
                onPressed: () {
                  setState(() { repositorio.limpiarSeleccion(); });
                  Navigator.pop(context);
                },
                child: const Text('Confirmar'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final libros = repositorio.obtenerLibros();
    final texto = busqueda.toLowerCase();
    final librosFiltrados = libros.where(
      (libro) => libro.titulo.toLowerCase().contains(texto) ||
          libro.autor.toLowerCase().contains(texto),
    ).toList();
    final totalSeleccionados =
        libros.where((libro) => libro.seleccionado).length;
    final superaMaximo = totalSeleccionados > maxLibros;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F7F6),
      appBar: AppBar(
        leading: const Icon(Icons.local_library),
        title: const Text('Préstamo de libros'),
        backgroundColor: Colors.teal.shade700,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            onSelected: (opcion) {
              setState(() {
                if (opcion == 'seleccionar') {
                  repositorio.seleccionarTodos();
                } else if (opcion == 'limpiar') {
                  repositorio.limpiarSeleccion();
                }
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'seleccionar',
                  child: Text('Seleccionar todos')),
              PopupMenuItem(value: 'limpiar',
                  child: Text('Limpiar selección')),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Buscar por título o autor',
                prefixIcon: Icon(Icons.search, color: Colors.teal.shade700),
                border: const OutlineInputBorder(),
                filled: true, fillColor: Colors.white,
              ),
              onChanged: (valor) {
                setState(() { busqueda = valor; });
              },
            ),
            const SizedBox(height: 12),
            Expanded(
              child: librosFiltrados.isEmpty
                  ? const Center(
                      child: Text('No se han encontrado libros',
                          style: TextStyle(fontSize: 16)),
                    )
                  : ListView.builder(
                      itemCount: librosFiltrados.length,
                      itemBuilder: (context, index) {
                        final libro = librosFiltrados[index];
                        return Card(
                          color: Colors.white,
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(12),
                            leading: CircleAvatar(
                              radius: 24,
                              backgroundColor: Colors.teal.shade50,
                              child: Icon(Icons.menu_book,
                                  color: Colors.teal.shade700),
                            ),
                            title: Text(libro.titulo,
                              style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text('${libro.autor} · ${libro.genero}'),
                            trailing: Checkbox(
                              value: libro.seleccionado,
                              activeColor: Colors.teal.shade700,
                              onChanged: (valor) {
                                setState(() {
                                  repositorio.cambiarSeleccion(libro, valor!);
                                });
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: superaMaximo
                    ? Colors.red.shade100
                    : Colors.teal.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Libros seleccionados',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text('$totalSeleccionados / $maxLibros',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold,
                      color: superaMaximo
                          ? Colors.red.shade800
                          : Colors.teal.shade700),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: solicitarPrestamo,
                icon: const Icon(Icons.outbox),
                label: const Text('Solicitar préstamo',
                    style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
