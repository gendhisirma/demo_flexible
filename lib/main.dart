import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(), // a. Tema gelap
      home: const MusicPlayerUI(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MusicPlayerUI extends StatelessWidget {
  const MusicPlayerUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(
        child: Text(
          "Pemutar Musik",
          style: TextStyle(fontSize: 20),
        ),
      ),
      // b. Control Bar di bawah layar
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10), // c
        color: Colors.black54,
        child: Row(
          children: [
            // Shuffle
            Expanded(
              child: IconButton(
                icon: const Icon(Icons.shuffle, color: Colors.white),
                onPressed: () {},
              ),
            ),
            // Previous
            Expanded(
              child: IconButton(
                icon: const Icon(Icons.skip_previous, color: Colors.white),
                onPressed: () {},
              ),
            ),
            // Play (lebih besar)
            Flexible(
              flex: 2,
              fit: FlexFit.tight,
              child: IconButton(
                icon: const Icon(
                  Icons.play_circle_fill,
                  color: Colors.white,
                  size: 50, // lebih besar biar menonjol
                ),
                onPressed: () {},
              ),
            ),
            // Next
            Expanded(
              child: IconButton(
                icon: const Icon(Icons.skip_next, color: Colors.white),
                onPressed: () {},
              ),
            ),
            // Repeat
            Expanded(
              child: IconButton(
                icon: const Icon(Icons.repeat, color: Colors.white),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
