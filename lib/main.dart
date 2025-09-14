import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const titleStyle = TextStyle(
      fontFamily: "serif",
      fontSize: 20,
      fontWeight: FontWeight.bold,
    );

    const textStyle = TextStyle(
      fontFamily: "serif",
      fontSize: 16,
      fontWeight: FontWeight.bold,
    );

    const photoTitleStyle = TextStyle(
      fontFamily: "serif",
      fontSize: 18,
      fontWeight: FontWeight.bold,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Colors of Netherlands", style: titleStyle),
        backgroundColor: Colors.pink.shade200,
        actions: const [
          Icon(Icons.settings),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 8),
            const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite, color: Colors.red, size: 40),
                SizedBox(height: 6),
                Text(
                  "Photo Treasures",
                  style: photoTitleStyle,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Image.asset(
              "assets/images/dutch1.jpg",
              width: double.infinity,
              height: 160,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 6),
            Image.asset(
              "assets/images/dutch2.jpg",
              width: double.infinity,
              height: 160,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 6),
            Image.asset(
              "assets/images/uva.jpg",
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                debugPrint("Button pressed");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink.shade200,
                foregroundColor: Colors.black,
              ),
              child: const Text(
                "Discover Memories",
                style: textStyle,
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

