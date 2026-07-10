import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  return runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.red,
        appBar: AppBar(title: Text('Dicee'), backgroundColor: Colors.red),
        body: DicePage(),
      ),
    ),
  );
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  int leftDiceNumber = 1;
  int rightDiceNumber = 1;

  void changeDiceFace() {
    final random = Random();
    leftDiceNumber = 1 + random.nextInt(6);
    rightDiceNumber = 1 + random.nextInt(6);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: InkWell(
                child: Image.asset('images/dice$leftDiceNumber.png'),
                onTap: () {
                  setState(() {
                    changeDiceFace();
                  });
                },
              ),
            ),
          ),
          // SizedBox(width: 20.0),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: InkWell(
                child: Image.asset('images/dice$rightDiceNumber.png'),
                onTap: () {
                  setState(() {
                    changeDiceFace();
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
