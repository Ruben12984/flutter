import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepPurple,
          leading: Icon(Icons.arrow_back, color: Colors.white),
          title: Text('Configuración', style: TextStyle(color: Colors.white)),
        ),
        body: Padding(
          padding: const EdgeInsetsGeometry.all(16.0),
          child: SingleChildScrollView(child: HomeScreen()),
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool notificaciones = true;
  bool recibirNovedades = false;
  double tamanoTexto = 18;
  String tema = 'Claro';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Notificaciones'),
            Switch(
              value: notificaciones,
              onChanged: (valor) {
                setState(() {
                  notificaciones = valor;
                });
              },
            ),
          ],
        ),
        Row(
          children: [
            Checkbox(
              value: recibirNovedades,
              onChanged: (valor) {
                setState(() {
                  recibirNovedades = valor!;
                });
              },
            ),
            const Text('Recibir novedades'),
          ],
        ),
        Text('Tamaño: ${tamanoTexto.round()}'),
        Slider(
          value: tamanoTexto,
          min: 14,
          max: 30,
          divisions: 16,
          label: tamanoTexto.round().toString(),
          onChanged: (valor) {
            setState(() {
              tamanoTexto = valor;
            });
          },
        ),
        Text('Texto de ejemplo', style: TextStyle(fontSize: tamanoTexto)),
        Align(
          alignment: Alignment.centerLeft,
          child: Text("Tema de la aplicacion"),
        ),
        RadioGroup<String>(
          groupValue: tema,
          onChanged: (valor) {
            setState(() {
              tema = valor!;
            });
          },
          child: Column(
            children: [
              Row(
                children: const [
                  Radio<String>(value: 'Claro'),
                  Text('Claro'),
                ],
              ),
              Row(
                children: const [
                  Radio<String>(value: 'Oscuro'),
                  Text('Oscuro'),
                ],
              ),
              Row(
                children: const [
                  Radio<String>(value: 'Sistema'),
                  Text('Sistema'),
                ],
              ),
              Container(
                color: const Color.fromARGB(255, 162, 133, 211),
                padding: EdgeInsets.all(10),
                
                child: Column(
                  children: [
                    Text("Configuracion Actual"),
                    Text("Notificaciones: $notificaciones" ),
                    Text("Novedades: $recibirNovedades"),
                    Text("Tamaño: ${tamanoTexto.round()}"),
                    Text("Tema: $tema")
                  ],
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
