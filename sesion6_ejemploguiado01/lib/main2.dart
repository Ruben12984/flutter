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
          title: Text(
            'Registro de usuario',
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Padding(
          padding: const EdgeInsetsGeometry.all(16.0),
          child: HomeScreen(),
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
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController nombreController = TextEditingController();
  final TextEditingController correoController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String? perfil;
  String resultado = '';

  bool contrasenaVisible = false;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          TextFormField(
            controller: nombreController,
            decoration: const InputDecoration(labelText: 'Nombre'),
            validator: (valor) {
              if (valor == null || valor.isEmpty) {
                return 'Introduce tu nombre';
              }
              return null;
            },
          ),

          TextFormField(
            controller: correoController,
            decoration: const InputDecoration(labelText: 'Correo electrónico'),
            validator: (valor) {
              if (valor == null || !valor.contains('@')) {
                return 'Introduce un correo válido';
              }
              return null;
            },
          ),

          TextFormField(
            controller: passwordController,
            obscureText: !contrasenaVisible,
            decoration: InputDecoration(
              labelText: 'Contraseña',
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    contrasenaVisible = !contrasenaVisible;
                  });
                },
                icon: Icon(
                  contrasenaVisible ? Icons.visibility : Icons.visibility_off,
                ),
              ),
            ),
            validator: (valor) {
              if (valor == null || valor.length < 6) {
                return 'Mínimo 6 caracteres';
              }
              return null;
            },
          ),

          DropdownButtonFormField<String>(
            initialValue: perfil,
            decoration: const InputDecoration(labelText: 'Perfil'),
            items: const [
              DropdownMenuItem(value: 'Alumno', child: Text('Alumno')),
              DropdownMenuItem(value: 'Profesor', child: Text('Profesor')),
            ],
            onChanged: (valor) {
              perfil = valor;
            },
            validator: (valor) {
              if (valor == null) {
                return 'Selecciona un perfil';
              }
              return null;
            },
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                setState(() {
                  resultado =
                      'Usuario: ${nombreController.text} - Perfil: $perfil';
                });
              }
            },
            child: const Text('Registrarse'),
          ),
          Text(resultado),
        ],
      ),
    );
  }
}
