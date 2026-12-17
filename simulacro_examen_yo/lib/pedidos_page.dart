import 'package:flutter/material.dart';
import 'package:simulacro_examen_yo/producto.dart';
import 'package:simulacro_examen_yo/productos_repository.dart';

class PedidosPage extends StatefulWidget {
  const new({super.key});

  @override
  State<PedidosPage> createState() => _PedidosPageState();
}

class _PedidosPageState extends State<PedidosPage> {
  final repository = ProductosRepository();
  String busqueda = "";

  @override
  Widget build(BuildContext context) {
    final productos = repository.obtenerProductos();
    final productosFiltrados = productos
        .where(
          (producto) =>
              producto.nombre.toLowerCase().contains(busqueda.toLowerCase()),
        )
        .toList();
    final totalSeleccionados = productos
        .where((producto) => producto.seleccionado == true)
        .length;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Pedido de material"),
        foregroundColor: Colors.white,
        leading: Icon(Icons.shopping_cart_outlined),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {
                if (value == "seleccion") {
                  repository.seleccionarTodos();
                }
                if (value == "limpiar") {
                  repository.limpiarSeleccion();
                }
              });
            },

            itemBuilder: (context) => const [
              PopupMenuItem(
                value: "seleccion",
                child: Text("seleccionar todos"),
              ),
              PopupMenuItem(value: "limpiar", child: Text("Limpiar seleccion")),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(24.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: Colors.blue),
                labelText: "Buscar material",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  busqueda = value;
                });
              },
            ),
            Expanded(
              child: ListView.builder(
                itemCount: productosFiltrados.length,
                itemBuilder: (context, index) {
                  final producto = productosFiltrados[index];
                  return Card(
                    color: Colors.white,
                    child: ListTile(
                      contentPadding: EdgeInsets.all(12),
                      leading: CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.blue.shade100,
                        child: Icon(Icons.monitor),
                      ),
                      title: Text(producto.nombre),
                      subtitle: Text(producto.categoria),
                      trailing: Checkbox(
                        value: producto.seleccionado,
                        onChanged: ((value) {
                          setState(() {
                            repository.cambiarSeleccion(producto, value!);
                          });
                        }),
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.blue.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Productos Seleccionados"),
                  Text("$totalSeleccionados"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
