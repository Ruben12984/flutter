class Producto {
  String nombre;
  String categoria;
  bool seleccionado;

  Producto({
    required this.nombre,
    required this.categoria,
    this.seleccionado = false,
  });
}
