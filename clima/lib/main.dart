import 'package:flutter/material.dart';
import 'package:clima/Screens/loading_screen.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// Changed to an async function with standard curly braces {}
void main() async {
  // Ensure Flutter bindings are initialized before loading the file
  WidgetsFlutterBinding.ensureInitialized();

  // Load the .env file from the root
  await dotenv.load(fileName: ".env");

  // Run the app after configurations are done
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: ThemeData.dark(), home: LoadingScreen());
  }
}
