import 'package:flutter/material.dart';

void main() {
  runApp(const App5());
}

class App5 extends StatelessWidget {
  const new({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "app5",
      home: Scaffold(
        appBar: AppBar(
          leading: Icon(Icons.arrow_back, size: 40, color: Colors.white),
          title: Text("Producto"),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.favorite, size: 40, color: Colors.red),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(27.0),
          child: Column(
            
            children: [
              Imagen(),
              TextoPrincipal(),
              Descripcion(),
              Precio(),
              Spacer(),
              BotonCarrito(),
            ],
          ),
        ),
      ),
    );
  }
}

class BotonCarrito extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {},
      label: Text("Agregar al carrito"),
      icon: Icon(Icons.shopping_cart),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        minimumSize: Size(210, 60),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}

class Precio extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        "Precio: \$99.99",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.green,
          
        ),
      ),
    );
  }
}

class Descripcion extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
      style: TextStyle(fontSize: 16),
      textAlign: TextAlign.center,
    );
  }
}

class TextoPrincipal extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "Descripción del producto",
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }
}

class Imagen extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.network(
        'https://picsum.photos/600/400',
        errorBuilder: (context, error, stackTrace) =>
            const Icon(Icons.image_not_supported, size: 80),
      ),
    );
  }
}

/*
class App4 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "app4",
      home: Scaffold(
        appBar: AppBar(
          title: Text("Tipo de botones"),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {},
                child: Text("Guardar"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize: Size(210, 80),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Cancelar",
                  style: TextStyle(fontSize: 20, color: Colors.blue),
                  
                ),
              ),
              OutlinedButton(
                onPressed: () {},
                child: Text("Editar"),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.blue,
                  minimumSize: Size(210, 80),
                  side: const BorderSide(color: Colors.blue, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.delete),
                style: IconButton.styleFrom(
                  foregroundColor: Colors.red,
                  backgroundColor: Colors.grey[200],
                  iconSize: 50,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
*/

/*
class App3 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "app1",
      home: Scaffold(
        appBar: AppBar(
          title: Text("Mi primera app flutter", style: TextStyle(color: Colors.white),),
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Image.network('https://picsum.photos/600/400',),
        )
      ),
    );
  }
}
*/

/*
class App2 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "App2",
      home: Scaffold(
        appBar: AppBar(
          title: Text("mi primera app flutter"),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
          backgroundColor: Colors.blue,
          leading: Icon(Icons.home, size: 40, color: Colors.white),
          actions: [
            Icon(Icons.info, size: 40, color: Colors.white),
            Icon(Icons.settings, size: 40, color: Colors.white),
          ],
        ),
        body: Center(
          child: Text(
            "bienvenido a mi aplicacion",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
          ),
        ),
      ),
    );
  }
}
*/

/*
class App1 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "app1",
      home: Scaffold(
        appBar: AppBar(
          title: Text("Mi primera app flutter"),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Text(
            "bienvenido a flutter",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
          ),
        ),
      ),
    );
  }
}
*/
