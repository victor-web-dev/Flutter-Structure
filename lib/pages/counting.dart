import 'package:flutter/material.dart';

class Counting extends StatefulWidget {
  const Counting({super.key});

  @override
  State<Counting> createState() => _CountingState();
}

class _CountingState extends State<Counting> {
  int count = 0;

  void increment() {
    setState(() {
      count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Counting - StatefulWidget")),
      body: Center(
        child: Column(
          children: [
            Text("You clicked: $count times", style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            ElevatedButton(onPressed: increment, child: Text("Click here")),
          ],
        ),
      ),
    );
  }
}
