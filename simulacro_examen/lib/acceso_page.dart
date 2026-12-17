import 'package:flutter/material.dart';
import 'pedidos_page.dart';

class AccesoPage extends StatefulWidget {
  const new({super.key});

  @override
  State<AccesoPage> createState() => _AccesoPageState();
}

class _AccesoPageState extends State<AccesoPage> {
  final pinController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool pinVisible = false;
  String mensajeError = '';

  void comprobarPin() {
    setState(() {
      mensajeError = '';
    });
    if (formKey.currentState!.validate()) {
      if (pinController.text == '1234') {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PedidosPage()),
        );
      } else {
        setState(() {
          mensajeError = 'PIN incorrecto';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        leading: const Icon(Icons.shopping_cart),
        title: const Text("Pedido del material"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsetsGeometry.all(24),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.blue.shade100,
                  child: Icon(Icons.pin, size: 50, color: Colors.blue.shade800),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Introduce tu pin",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: 250,
                  child: TextFormField(
                    controller: pinController,
                    keyboardType: TextInputType.number,
                    obscureText: !pinVisible,
                    maxLength: 4,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 24, letterSpacing: 12),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                      counterText: "",
                      errorStyle: TextStyle(letterSpacing: 0),
                    ),
                    validator: (valor) {
                      if (valor == null || int.tryParse(valor) == null) {
                        return 'introduce el PIN';
                      }
                      if (valor.length != 4 || int.tryParse(valor) == null) {
                        return 'Introduce 4 digitos';
                      }
                      return null;
                    },
                  ),
                  
                ),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 12,),
                    const Text("Mostrar pin"),
                    const SizedBox(width: 12),
                    Switch(
                      value: pinVisible,
                      onChanged: (valor) {
                        setState(() {
                          pinVisible = valor;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(mensajeError, style: TextStyle(color: Colors.red)),
                const SizedBox(height: 12),
                SizedBox(
                  width: 180,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade800,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),

                    onPressed: comprobarPin,
                    child: const Text("acceder"),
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
