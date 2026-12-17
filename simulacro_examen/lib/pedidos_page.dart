import 'package:flutter/material.dart';
import 'package:simulacro_examen/producto_repository.dart';

class PedidosPage extends StatefulWidget {
  const new({super.key});

  @override
  State<PedidosPage> createState() => _PedidosPageState();
}

class _PedidosPageState extends State<PedidosPage> {
  final repositorio = ProductosRepository();
  String busqueda = "";

  void gestionarMenu(String opcion) {
    setState(() {
      if (opcion == 'seleccionar') {
        repositorio.seleccionarTodos();
      } else if (opcion == 'limpiar') {
        repositorio.limpiarSeleccion();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final productos = repositorio.obtenerProductos();
    final productosFiltrados = productos
        .where(
          (producto) =>
              producto.nombre.toLowerCase().contains(busqueda.toLowerCase()),
        )
        .toList();
    final totalSeleccionados = productos
        .where((producto) => producto.seleccionado)
        .length;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        leading: const Icon(Icons.shopping_cart),
        title: const Text("Pedido del material"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            onSelected: gestionarMenu,
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'seleccionar',
                child: Text('Seleccionar todos'),
              ),
              PopupMenuItem(value: 'limpiar', child: Text('Limpiar selección')),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Buscar material',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: (valor) {
                setState(() {
                  busqueda = valor;
                });
              },
            ),
            const SizedBox(height: 12),
            Expanded(
              child: productosFiltrados.isEmpty
                  ? const Center(child: Text('No se ha encontrado material'))
                  : ListView.builder(
                      itemCount: productosFiltrados.length,
                      itemBuilder: (context, index) {
                        final producto = productosFiltrados[index];
                        return Card(
                          child: CheckboxListTile(
                            secondary: CircleAvatar(
                              backgroundColor: Colors.blue.shade100,
                              child: Icon(
                                Icons.inventory_2,
                                color: Colors.blue.shade800,
                              ),
                            ),
                            title: Text(producto.nombre),
                            subtitle: Text(producto.categoria),
                            value: producto.seleccionado,
                            onChanged: (valor) {
                              setState(() {
                                repositorio.cambiarSeleccion(
                                  producto,
                                  valor ?? false,
                                );
                              });
                            },
                          ),
                        );
                      },
                    ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Productos seleccionados',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '$totalSeleccionados',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
