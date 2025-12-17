import 'package:flutter/material.dart';

class StatefulCycle extends StatefulWidget {
  const StatefulCycle({super.key});

  @override
  State<StatefulCycle> createState() => _StatefulCycleState();
}

class _StatefulCycleState extends State<StatefulCycle> {
  @override
  void initState() {
    super.initState();
    print('initState: Widget inserted in the tree');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print("didChangeDependencies: widget called dependencies");
  }

  @override
  void didUpdateWidget(StatefulCycle oldWidget) {
    super.didUpdateWidget(oldWidget);
    print("didUpdateWidget called, properties changed.");
  }

  @override
  void dispose() {
    super.dispose();
    print("dispose called, widget removed from the tree");
  }

  @override
  Widget build(BuildContext context) {
    print("Widget built or rebuilt.");
    return const Placeholder();
  }
}
