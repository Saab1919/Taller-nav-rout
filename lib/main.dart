import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reto Flutter',
      home: InicioScreen(),
    );
  }
}

class InicioScreen extends StatefulWidget {
  @override
  _InicioScreenState createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {

  int numeroFinal = 0;

  void irAlContador() async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ContadorScreen(),
      ),
    );

    if (resultado != null) {
      setState(() {
        numeroFinal = resultado;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Inicio")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "Número final: $numeroFinal",
              style: TextStyle(fontSize: 22),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: irAlContador,
              child: Text("Ir al Contador"),
            ),

          ],
        ),
      ),
    );
  }
}

class ContadorScreen extends StatefulWidget {
  @override
  _ContadorScreenState createState() => _ContadorScreenState();
}

class _ContadorScreenState extends State<ContadorScreen> {

  int contador = 0;

  void sumar() {
    setState(() {
      contador++;
    });
  }

  void volver() {
    Navigator.pop(context, contador);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contador")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "$contador",
              style: TextStyle(fontSize: 40),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: sumar,
              child: Text("Sumar 1"),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: volver,
              child: Text("Volver al Inicio"),
            ),

          ],
        ),
      ),
    );
  }
}