import 'package:flutter/material.dart';
import 'drawer_app.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Menu Gmail',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ma page Gmail")),

      drawer: GmailDrawer(), // Menu latéral

      body: Center(child: Text("Contenu principal")),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color.fromARGB(255, 71, 70, 70),
        foregroundColor: const Color.fromARGB(255, 241, 187, 143),
        onPressed: () {
          print("Nouveau message !");
        },
        icon: Icon(Icons.edit),
        label: Text("Nouveau message"),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
