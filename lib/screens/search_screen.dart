import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    // Avoid nested Scaffold when used inside TabBarView.
    return SafeArea(
      child: Center(
        child: Text(
          "Search — hi",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
