import 'package:flutter/material.dart';

/// Counter Widget showing completed / total tasks
class Counter extends StatelessWidget {
  final int calulateTrue;
  final int lenghtList;

  const Counter({
    super.key,
    required this.calulateTrue,
    required this.lenghtList,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      "$calulateTrue / $lenghtList",
      style: TextStyle(
        fontSize: 35,
        fontWeight: FontWeight.bold,
        color: calulateTrue == lenghtList ? Colors.green : Colors.red,
      ),
    );
  }
}
