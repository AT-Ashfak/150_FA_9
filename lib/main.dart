import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Column and Row Layout'),
          centerTitle: true,
          backgroundColor: Colors.blueGrey,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Row 1: Numbers 1, 2, 3
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  buildBox(Colors.red, '1'),
                  SizedBox(width: 20),
                  buildBox(Colors.green, '2'),
                  SizedBox(width: 20),
                  buildBox(Colors.blue, '3'),
                ],
              ),
              SizedBox(height: 40),

              // Large Container
              Container(
                padding: EdgeInsets.symmetric(vertical: 25, horizontal: 40),
                color: Colors.orange,
                child: Text(
                  'Large Container',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 40),

              // Row 2: Left, Right
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  buildBox(Colors.purple, 'Left'),
                  SizedBox(width: 20),
                  buildBox(Colors.teal, 'Right'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildBox(Color color, String text) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 25),
      color: color,
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}
