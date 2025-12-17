import 'package:flutter/material.dart';
import 'package:trilhaap/pages/stateful_cycle.dart';

class ParentStatefulcycle extends StatefulWidget {
  const ParentStatefulcycle({super.key});

  @override
  State<ParentStatefulcycle> createState() => _ParentStatefulcycleState();
}

class _ParentStatefulcycleState extends State<ParentStatefulcycle> {
  Color currentColor = Colors.blue;

  void changeColor() {
    setState(() {
      currentColor = currentColor == Colors.blue ? Colors.purple : Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Life Cycle - Stateful Widget (Parent)")),
      body: Center(
        child: Column(
          children: [
            Text("Simulating the life cycles...", textAlign: TextAlign.center),
            SizedBox(height: 20),
            StatefulCycle(color: currentColor),
            SizedBox(height: 20),
            ElevatedButton(onPressed: changeColor, child: Text("Change Color")),
          ],
        ),
      ),
    );
  }
}
