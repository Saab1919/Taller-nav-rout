import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Row(
          children: [
            Container(
              padding: EdgeInsets.all(30),
              width: 400,
              height: 800,
              child: description,
            ),
            imageCook
          ],
        ),
      ),
    );
  }
}

const ratings = Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    Row(
      children: [
        Icon(Icons.star),
        Icon(Icons.star),
        Icon(Icons.star),
        Icon(Icons.star),
        Icon(Icons.star),
      ],
    ),
    Text(
      "170 Reviews",
      style: TextStyle(fontWeight: FontWeight.bold),
    )
  ],
);

const iconsDescription = Row(
  mainAxisAlignment: MainAxisAlignment.spaceAround,
  children: [
    Column(
      children: [
        Icon(
          Icons.kitchen,
          color: Colors.green,
        ),
        Text(
          "PREP:",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        Text(
          "25 min",
          style: TextStyle(fontWeight: FontWeight.bold),
        )
      ],
    ),
    Column(
      children: [
        Icon(
          Icons.timer,
          color: Colors.green,
        ),
        Text(
          "COOK:",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        Text(
          "1 hr",
          style: TextStyle(fontWeight: FontWeight.bold),
        )
      ],
    ),
    Column(
      children: [
        Icon(
          Icons.restaurant,
          color: Colors.green,
        ),
        Text(
          "FEEDS:",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        Text(
          "4-6",
          style: TextStyle(fontWeight: FontWeight.bold),
        )
      ],
    ),
  ],
);

const description = Center(
  child: Column(
    children: [
      SizedBox(
        height: 50,
        width: 100,
      ),
      Text(
        "Stiven Mesa Londoño",
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
      ),
      SizedBox(
        height: 10,
      ),
      Text(
        "En 2021 firmó con Warner Music Latina y lanzó su álbum debut Hecho en Medellín, cuyo sencillo «Medallo» alcanzó el número uno en Colombia y superó los 400 millones de reproducciones en YouTube. El disco también incluyó un tema inspirado en Octavio Mesa.",
        style: TextStyle(fontSize: 18),
      ),
      SizedBox(
        height: 20,
      ),
      ratings,
      SizedBox(
        height: 30,
      ),
      iconsDescription
    ],
  ),
);

final imageCook = Container(
  width: 550,
  height: 600,
  decoration: BoxDecoration(
    // Para que no se vea tan cuadrado
    image: DecorationImage(
      image: AssetImage("Strawberry.jpg"), // Aquí pones el nombre de tu archivo
      fit: BoxFit.cover, // Esto hace que la imagen llene todo el container
    ),
  ),
);
