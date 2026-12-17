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
