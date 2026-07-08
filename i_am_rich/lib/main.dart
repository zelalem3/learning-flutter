import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("I am rich"),
          backgroundColor: Colors.blueGrey,
        ),
        backgroundColor: Colors.red,
        body: Image(image: AssetImage('images/diamond.png')),
      ),
    ),
  );
}
