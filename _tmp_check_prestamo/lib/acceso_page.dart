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
