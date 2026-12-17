import 'package:flutter/material.dart';

void main() {
  runApp(const App2());
}

class App2 extends StatelessWidget {
  const App2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "app2",
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("Detalle del producto"),
          foregroundColor: Colors.white,
          centerTitle: true,
          leading: Icon(Icons.arrow_back, color: Colors.white),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(Icons.favorite_border)),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            children: [
              Image.network(
                "https://images.pexels.com/photos/8473534/pexels-photo-8473534.jpeg",
                width: 700,
                height: 300,
                fit: BoxFit.cover,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      "Zapatillas deportivas",
                      style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: const Color.fromARGB(255, 233, 213, 31),
                        size: 26,
                      ),
                      Text(
                        "4.5",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Zapatillas comodas y ligeras para el dia a dia",
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "59.99 €",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 220, 220, 220),
                  borderRadius: BorderRadius.circular(5),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.local_shipping_outlined, color: Colors.blue),
                    SizedBox(width: 6),
                    Flexible(child: Text("Envio gratis En 24-48 horas")),
                    SizedBox(width: 12),
                    Icon(Icons.verified_user_outlined, color: Colors.blue),
                    SizedBox(width: 6),
                    Flexible(child: Text("Devolucion gratis en 30 dias")),
                  ],
                ),
              ),
              Spacer(),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)
                    ),
                    backgroundColor: Colors.blue
                  ),
                  icon: Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 30,),
                  label: Text("Añadir al carrito", style: TextStyle(color: Colors.white, fontSize: 20)),

                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
