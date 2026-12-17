import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SelectorCantidad(),
    );
  }
}

class CantidadScreen extends StatelessWidget {
  const CantidadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('')),
      body: const Center(child: SelectorCantidad()),
    );
  }
}

class SelectorCantidad extends StatefulWidget {
  const SelectorCantidad({super.key});

  @override
  State<SelectorCantidad> createState() => _SelectorCantidadState();
}

class _SelectorCantidadState extends State<SelectorCantidad> {
  int cantidad = 1;


  void incrementar() {
    setState(() {
      cantidad++;
    });
  }

  void decrementar() {
    if (cantidad > 1) {
      setState(() {
        cantidad--;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$cantidad')),
      body: Center(
        child: Fila(cantidad: cantidad, incrementar: incrementar, decrementar: decrementar,),
      ),
    );
  }
}

class Fila extends StatelessWidget {
  const new({
    super.key,
    required this.cantidad,
    required this.incrementar,
    required this.decrementar,
  
  });

  final int cantidad;
  final int preciofinal = 12;
  final VoidCallback incrementar;
  final VoidCallback decrementar;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(onPressed: decrementar, icon: const Icon(Icons.remove)),
                SizedBox(width: 20),
                Text('$cantidad', style: const TextStyle(fontSize: 32)),
                SizedBox(width: 20),
                IconButton(onPressed: incrementar, icon: const Icon(Icons.add)),
              ],
            ),
            Text("precio por entrada 12€"),
            Text("total:  " '${cantidad * preciofinal}')
      ],
    );
  }
}