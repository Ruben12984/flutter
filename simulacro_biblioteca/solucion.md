# Solución · Préstamo de libros

> ⚠️ Ábrela solo cuando hayas terminado el examen.
>
> Esta solución ha pasado `flutter analyze` sin avisos y unas pruebas automáticas de todas las comprobaciones del enunciado.

## `lib/libro.dart`

```dart
class Libro {
  String titulo;
  String autor;
  String genero;
  bool seleccionado;

  Libro({
    required this.titulo,
    required this.autor,
    required this.genero,
    this.seleccionado = false,
  });
}
```

## `lib/libros_repository.dart`

```dart
import 'libro.dart';

class LibrosRepository {
  final List<Libro> _libros = [
    Libro(titulo: 'El Quijote', autor: 'Miguel de Cervantes', genero: 'Novela'),
    Libro(titulo: 'La casa de Bernarda Alba', autor: 'Federico García Lorca', genero: 'Teatro'),
    Libro(titulo: 'Marianela', autor: 'Benito Pérez Galdós', genero: 'Novela'),
    Libro(titulo: 'Platero y yo', autor: 'Juan Ramón Jiménez', genero: 'Prosa poética'),
    Libro(titulo: 'Campos de Castilla', autor: 'Antonio Machado', genero: 'Poesía'),
    Libro(titulo: 'Luces de bohemia', autor: 'Ramón María del Valle-Inclán', genero: 'Teatro'),
    Libro(titulo: 'La colmena', autor: 'Camilo José Cela', genero: 'Novela'),
    Libro(titulo: 'Rimas', autor: 'Gustavo Adolfo Bécquer', genero: 'Poesía'),
  ];

  List<Libro> obtenerLibros() {
    return List.of(_libros);
  }

  List<Libro> obtenerSeleccionados() {
    return _libros.where((libro) => libro.seleccionado).toList();
  }

  void cambiarSeleccion(Libro libro, bool seleccionado) {
    libro.seleccionado = seleccionado;
  }

  void seleccionarTodos() {
    for (final libro in _libros) {
      libro.seleccionado = true;
    }
  }

  void limpiarSeleccion() {
    for (final libro in _libros) {
      libro.seleccionado = false;
    }
  }
}
```

## `lib/main.dart`

```dart
import 'package:flutter/material.dart';
import 'acceso_page.dart';

void main() {
  runApp(
    const MaterialApp(
      home: AccesoPage(),
      debugShowCheckedModeBanner: false,
    ),
  );
}
```

## `lib/acceso_page.dart`

```dart
import 'package:flutter/material.dart';
import 'prestamo_page.dart';

class AccesoPage extends StatefulWidget {
  const AccesoPage({super.key});

  @override
  State<AccesoPage> createState() => _AccesoPageState();
}

class _AccesoPageState extends State<AccesoPage> {
  final codigoController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool codigoVisible = false;
  String mensajeError = '';
  int intentosRestantes = 3;

  void comprobarCodigo() {
    setState(() {
      mensajeError = '';
    });
    if (formKey.currentState!.validate()) {
      if (codigoController.text == '202612') {
        setState(() {
          intentosRestantes = 3;
        });
        codigoController.clear();
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PrestamoPage()),
        );
      } else {
        setState(() {
          intentosRestantes--;
          if (intentosRestantes == 0) {
            mensajeError = 'Acceso bloqueado. Contacta con la biblioteca.';
          } else {
            mensajeError =
                'Código incorrecto. Intentos restantes: $intentosRestantes';
          }
        });
      }
    }
  }

  @override
  void dispose() {
    codigoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bloqueado = intentosRestantes == 0;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F7F6),
      appBar: AppBar(
        leading: const Icon(Icons.local_library),
        title: const Text('Biblioteca del centro'),
        backgroundColor: Colors.teal.shade700,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.teal.shade100,
                  child: Icon(Icons.lock, size: 50,
                      color: Colors.teal.shade700),
                ),
                const SizedBox(height: 24),
                const Text('Acceso de socios', style: TextStyle(
                    fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),
                SizedBox(
                  width: 260,
                  child: TextFormField(
                    controller: codigoController,
                    enabled: !bloqueado,
                    keyboardType: TextInputType.number,
                    obscureText: !codigoVisible,
                    maxLength: 6,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 24, letterSpacing: 8),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(), filled: true,
                      fillColor: Colors.white, counterText: '',
                      errorStyle: TextStyle(letterSpacing: 0),
                    ),
                    validator: (valor) {
                      if (valor == null || valor.isEmpty) {
                        return 'Introduce el código';
                      }
                      if (valor.length != 6 || int.tryParse(valor) == null) {
                        return 'El código debe tener 6 dígitos';
                      }
                      return null;
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Mostrar código'),
                    const SizedBox(width: 12),
                    Switch(
                      value: codigoVisible,
                      activeThumbColor: Colors.teal.shade700,
                      onChanged: (valor) {
                        setState(() { codigoVisible = valor; });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(mensajeError,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 12),
                SizedBox(
                  width: 180,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: bloqueado ? null : comprobarCodigo,
                    child: const Text('Entrar'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

## `lib/prestamo_page.dart`

```dart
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
```

## Claves para corregirte

- **Repositorio:** `obtenerLibros()` devuelve `List.of(_libros)`, una copia. La interfaz solo cambia los datos llamando a `cambiarSeleccion`, `seleccionarTodos` y `limpiarSeleccion`, siempre dentro de `setState()`.
- **Intentos:** el intento solo se gasta *dentro* del `if (validate())`, así que un formato incorrecto no cuenta. El bloqueo se consigue con `onPressed: bloqueado ? null : comprobarCodigo` y `enabled: !bloqueado`.
- **Búsqueda doble:** `titulo.toLowerCase().contains(texto) || autor.toLowerCase().contains(texto)`.
- **Mensaje vacío:** operador ternario dentro del `Expanded`: `librosFiltrados.isEmpty ? Center(...) : ListView.builder(...)`.
- **Contador:** se calcula sobre `libros` (todos), no sobre `librosFiltrados`.
- **Color condicional:** `color: superaMaximo ? Colors.red.shade100 : Colors.teal.shade100`.
- **Lista de títulos en el diálogo:** `seleccionados.map((libro) => '• ${libro.titulo}').join('\n')`.
- **Orden en Confirmar:** primero `setState(() { repositorio.limpiarSeleccion(); })` y luego `Navigator.pop(context)`.
