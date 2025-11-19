import 'package:flutter/material.dart';

List<String> images = [
  "assets/w4-s2/bird.jpg",
  "assets/w4-s2/bird2.jpg",
  "assets/w4-s2/insect.jpg",
  "assets/w4-s2/girl.jpg",
  "assets/w4-s2/man.jpg",
];
void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: MyImgaeViewer()),
  );
}

class MyImgaeViewer extends StatefulWidget {
  const MyImgaeViewer({super.key});

  @override
  State<MyImgaeViewer> createState() => _MyImgaeViewerState();
}

class _MyImgaeViewerState extends State<MyImgaeViewer> {
  int currentIndex = 0;

  void viewPrevious() {
    setState(() {
      if (currentIndex > 0) {
        currentIndex--;
      } else {
        currentIndex = images.length - 1;
      }
    });
  }

  void viewNext() {
    setState(() {
      if (currentIndex < images.length - 1) {
        currentIndex++;
      } else {
        currentIndex = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        backgroundColor: Colors.green[400],
        title: const Text('Image viewer'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.navigate_before),
            tooltip: 'Go to the previous image',
            onPressed: viewPrevious,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 50, 0),
            child: IconButton(
              icon: const Icon(Icons.navigate_next),
              tooltip: 'Go to the next image',
              onPressed: viewNext,
            ),
          ),
        ],
      ),
      body: Center(
        child: Image.asset(images[currentIndex], fit: BoxFit.contain),
      ),
    );
  }
}
// Q1 - the type of state that i need to keep is currentIndex , which it represent the whole image
// Q2 - Base on the widget tree, the widget that wrap into stateful widget is Image widget, because it load the diffrent image base on