import 'package:flutter/material.dart';

void main() {
  runApp(const App1());
}

class App1 extends StatelessWidget {
  const App1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "App1",
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("Mi presentacion"),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Center(
            child: Column(
              children: [
                Center(
                    child: CircleAvatar(
                      radius: 100,
                      child: Icon(Icons.person, size: 147),
                    ),
                  ),
                  SizedBox(height: 30,),
                Text(
                  "Maria Garcia",
                  style: TextStyle(fontSize: 35.5, fontWeight: FontWeight.bold),
                ),
                Text("Desarrolladora Móvil", style: TextStyle(fontSize: 20.1)),
                const SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.mail, color: Colors.blue, size: 35),
                    SizedBox(width: 10,),
                    Text("maria@email.com", style: TextStyle(fontSize: 18)),
                  ],
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 15,
                  ),
                  child: Text(
                    "Me apasiona crear aplicaciones móviles que mejoren la vida de las personas",
                    style: TextStyle(fontSize: 20),
                    textAlign: TextAlign.center,
                  ),
                ),
                Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      "Contactar",
                      style: TextStyle(color: Colors.white, fontSize: 20)
                    ),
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
