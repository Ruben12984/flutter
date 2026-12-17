import 'package:flutter/material.dart';
import 'package:simulacro_examen_yo/pedidos_page.dart';

class AccesoPage extends StatefulWidget {
  const new({super.key});

  @override
  State<AccesoPage> createState() => _AccesoPageState();
}

class _AccesoPageState extends State<AccesoPage> {
  final pinController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool ocultarPin = false;
  String mensajeError = "";

  void comprobarPin() {
    setState(() {
      mensajeError = "";
    });
    if (formKey.currentState!.validate()) {
      if (pinController.text == "1234") {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PedidosPage()),
        );
      } else {
        setState(() {
          mensajeError = "Pin incorrecto";
        });
      }
    }
  }

  @override
  void dispose() {
    pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Pedido de material"),
        foregroundColor: Colors.white,
        leading: Icon(Icons.shopping_cart_outlined),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsetsGeometry.all(24.0),
          child: Form(
            key: formKey,
            child: Column(
              spacing: 15,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.blue.shade200,
                  child: Icon(Icons.pin, size: 60),
                ),
                Text(
                  "Introduce tu pin",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  width: 200,
                  child: TextFormField(
                    controller: pinController,
                    keyboardType: TextInputType.number,
                    obscureText: !ocultarPin,
                    maxLength: 4,
                    textAlign: TextAlign.center,
                    validator: (valor) {
                      if (valor == null || valor.isEmpty) {
                        return "introduce el pin";
                      }
                      if (valor.length != 4 || int.tryParse(valor) == null) {
                        return "introduce 4 digitos";
                      }
                      return null;
                    },
                    style: TextStyle(fontSize: 24, letterSpacing: 12),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      fillColor: Colors.white,
                      counterText: "",
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Mostrar pin"),
                    Switch(
                      value: ocultarPin,
                      activeThumbColor: Colors.blue,
                      onChanged: (valor) {
                        setState(() {
                          ocultarPin = valor;
                        });
                      },
                    ),
                  ],
                ),
                Text(mensajeError, style: TextStyle(color: Colors.red)),
                SizedBox(
                  width: 170,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: comprobarPin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: Text("Acceder"),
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
