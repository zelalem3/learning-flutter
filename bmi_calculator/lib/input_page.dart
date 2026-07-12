import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

const bottomContainerHeight = 80.0;
const activeCardColor = Color(0xFF1D1E33);
const bottomContainerColor = Color(0xFFEB1555);

class InputPage extends StatefulWidget {
  @override
  _InputPageState createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('BMI CALCULATOR')),
      body: Column(
        crossAxisAlignment:
            CrossAxisAlignment.stretch, // Forces children to fill width
        children: [
          // Top Row wrapped in Expanded
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ReusableCard(
                  colour: activeCardColor,
                  cardChild: FaIcon(FontAwesomeIcons.mars, size: 80),
                ),

                SizedBox(height: 15.0),

                ReusableCard(
                  colour: activeCardColor,
                  cardChild: FaIcon(FontAwesomeIcons.venus, size: 80),
                ),
              ],
            ),
          ),
          // Middle Row wrapped in Expanded
          Expanded(
            child: Row(
              children: [
                ReusableCard(colour: activeCardColor, cardChild: Container()),
              ],
            ),
          ),
          // Bottom Row wrapped in Expanded
          Expanded(
            child: Row(
              children: [
                ReusableCard(colour: activeCardColor, cardChild: Container()),
                ReusableCard(colour: activeCardColor, cardChild: Container()),
              ],
            ),
          ),

          Container(
            color: bottomContainerColor,
            margin: EdgeInsets.only(top: 10.0),
            width: double.infinity,
            height: bottomContainerHeight,
          ),
        ],
      ),
    );
  }
}

class ReusableCard extends StatelessWidget {
  final colour;
  final Widget cardChild;

  ReusableCard({required this.colour, required this.cardChild});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(15.0),
        decoration: BoxDecoration(
          color: colour,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: cardChild,
      ),
    );
  }
}

class IconContent extends StatelessWidget {
  final IconData icon;
  final String label;

  const IconContent({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 80.0),
        SizedBox(height: 15.0),
        Text(label, style: TextStyle(fontSize: 18.0, color: Color(0xFF8D8E98))),
      ],
    );
  }
}
