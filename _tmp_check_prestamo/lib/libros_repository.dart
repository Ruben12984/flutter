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
