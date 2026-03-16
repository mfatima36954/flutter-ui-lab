import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Root App
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter UI Lab',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

// --------------------
// Screen 1 - StatelessWidget
// --------------------
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome to Flutter UI Lab", style: TextStyle(fontSize: 22)),

            SizedBox(height: 20),

            Image.network(
              'https://upload.wikimedia.org/wikipedia/commons/1/17/Google-flutter-logo.png',
              height: 120,
            ),

            SizedBox(height: 20),

            ElevatedButton(
              child: Text("Go to Interaction Screen"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => InteractionScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// --------------------
// Screen 2 - StatefulWidget
// --------------------
class InteractionScreen extends StatefulWidget {
  @override
  _InteractionScreenState createState() => _InteractionScreenState();
}

class _InteractionScreenState extends State<InteractionScreen> {
  String message = "Press the button";

  void changeText() {
    setState(() {
      message = "Button Pressed!";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Interaction Screen")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(message, style: TextStyle(fontSize: 24)),

            SizedBox(height: 20),

            ElevatedButton(onPressed: changeText, child: Text("Press Me")),
          ],
        ),
      ),
    );
  }
}
