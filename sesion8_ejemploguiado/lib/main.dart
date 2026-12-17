import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: InicioPage(),
    debugShowCheckedModeBanner: false));
}

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Biblioteca')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        scrollDirection: Axis.vertical,
        children: const [
          ListTile(leading: Icon(Icons.book), title: Text('Dune'),
            subtitle: Text('Frank Herbert'),
            trailing: Chip(label: Text('Ciencia ficción'))),
          
          Divider(),

          ListTile(leading: Icon(Icons.book), title: Text('El Hobbit'),
            subtitle: Text('J. R. R. Tolkien'),
            trailing: Chip(label: Text('Fantasía'))),
          
          Divider(),
          
          ListTile(leading: Icon(Icons.book), title: Text('Fundación'),
            subtitle: Text('Isaac Asimov'),
            trailing: Chip(label: Text('Ciencia ficción'))),
        ],
      ),
    );
  }
}

