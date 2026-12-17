import 'package:flutter/material.dart';

class Libro {
  final String titulo;
  final String autor;
  final String genero;

  Libro({required this.titulo, required this.autor, required this.genero});
}

void main() {
  runApp(
    const MaterialApp(home: InicioPage(), debugShowCheckedModeBanner: false),
  );
}

class InicioPage extends StatefulWidget {
  const InicioPage({super.key});

  @override
  State<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  final List<Libro> libros = [
    Libro(titulo: 'Dune', autor: 'Frank Herbert', genero: 'Ciencia ficción'),
    Libro(titulo: 'El Hobbit', autor: 'J. R. R. Tolkien', genero: 'Fantasía'),
    Libro(
      titulo: 'Fundación',
      autor: 'Isaac Asimov',
      genero: 'Ciencia ficción',
    ),
  ];
  String mensaje = 'Selecciona un libro';
  String busqueda = '';

  void mostrarFicha(Libro libro) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(libro.titulo),
          content: Text('Autor: ${libro.autor}\nGénero: ${libro.genero}'),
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

  final tituloController = TextEditingController();
  final autorController = TextEditingController();
  final generoController = TextEditingController();

  @override
  void dispose() {
    tituloController.dispose();
    autorController.dispose();
    generoController.dispose();
    super.dispose();
  }

  void mostrarFormulario(Libro? libro) {
    tituloController.text = libro?.titulo ?? '';
    autorController.text = libro?.autor ?? '';
    generoController.text = libro?.genero ?? '';
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(libro == null ? 'Nuevo libro' : 'Editar libro'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: tituloController,
                  decoration: const InputDecoration(labelText: 'Título'),
                ),
                TextField(
                  controller: autorController,
                  decoration: const InputDecoration(labelText: 'Autor'),
                ),
                TextField(
                  controller: generoController,
                  decoration: const InputDecoration(labelText: 'Género'),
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
                if (tituloController.text.trim().isEmpty) return;
                final nuevo = Libro(
                  titulo: tituloController.text.trim(),
                  autor: autorController.text,
                  genero: generoController.text,
                );
                setState(() {
                  if (libro == null) {
                    libros.add(nuevo);
                  } else {
                    libros[libros.indexOf(libro)] = nuevo;
                  }
                  mensaje = 'Libro guardado: ${nuevo.titulo}';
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

  void confirmarEliminar(Libro libro) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Eliminar libro'),
          content: Text('¿Quieres eliminar ${libro.titulo}?'),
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
                  libros.remove(libro);
                  mensaje = 'Libro eliminado: ${libro.titulo}';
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

  @override
  Widget build(BuildContext context) {
    final librosFiltrados = libros
        .where(
          (libro) =>
              libro.titulo.toLowerCase().contains(busqueda.toLowerCase()),
        )
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Biblioteca')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Buscar',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (valor) {
                setState(() {
                  busqueda = valor;
                });
              },
            ),
            ElevatedButton(
              onPressed: () {
                mostrarFormulario(null);
              },
              child: const Text('Añadir libro'),
            ),
            Text(mensaje),
            Expanded(
              child: ListView.builder(
                itemCount: librosFiltrados.length,
                itemBuilder: (context, index) {
                  final libro = librosFiltrados[index];
                  return Card(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ListTile(
                          leading: const Icon(Icons.book),
                          title: Text(libro.titulo),
                          trailing: PopupMenuButton<String>(
                            onSelected: (opcion) {
                              if (opcion == 'editar') {
                                mostrarFormulario(libro);
                              } else if (opcion == 'eliminar') {
                                confirmarEliminar(libro);
                              }
                            },
                            itemBuilder: (context) => const [
                              PopupMenuItem(
                                value: 'editar',
                                child: Text('Editar'),
                              ),
                              PopupMenuItem(
                                value: 'eliminar',
                                child: Text('Eliminar'),
                              ),
                            ],
                          ),
                          subtitle: Text(libro.autor),
                          onTap: () {
                            setState(() {
                              mensaje = 'Seleccionado: ${libro.titulo}';
                            });
                          },
                          onLongPress: () {
                            mostrarFicha(libro);
                          },

                          // Aquí añadiremos más acciones.
                        ),
                        const Divider(),
                        Padding(
                          padding: const EdgeInsets.only(left: 12, bottom: 8),
                          child: Chip(label: Text(libro.genero)),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
