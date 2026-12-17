import 'producto.dart';

class ProductosRepository {
  final List<Producto> _productos = [
    Producto(nombre: 'Teclado', categoria: 'Periféricos'),
    Producto(nombre: 'Ratón', categoria: 'Periféricos'),
    Producto(nombre: 'Monitor', categoria: 'Pantallas'),
    Producto(nombre: 'Cable HDMI', categoria: 'Conectividad'),
    Producto(nombre: 'Memoria USB', categoria: 'Almacenamiento'),
    Producto(nombre: 'Disco SSD', categoria: 'Almacenamiento'),
    Producto(nombre: 'Webcam', categoria: 'Periféricos'),
    Producto(nombre: 'Cable Ethernet', categoria: 'Conectividad'),
  ];

  List<Producto> obtenerProductos() {
    return List.of(_productos);
  }

  void cambiarSeleccion(Producto producto, bool seleccionado) {
    producto.seleccionado = seleccionado;
  }

  void seleccionarTodos() {
    for (final producto in _productos) {
      producto.seleccionado = true;
    }
  }

  void limpiarSeleccion() {
    for (final producto in _productos) {
      producto.seleccionado = false;
    }
  }
}
