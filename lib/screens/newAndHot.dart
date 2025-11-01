import 'package:flutter/material.dart';

class newAndHot extends StatefulWidget {
  const newAndHot({super.key});

  @override
  State<newAndHot> createState() => _newAndHotState();
}

class _newAndHotState extends State<newAndHot> {
  @override
  Widget build(BuildContext context) {
    // Use SafeArea + Center instead of nested Scaffold so content
    // is not obstructed when used inside the TabBarView.
    return SafeArea(
      child: Center(
        child: Text(
          "New and Hot",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

