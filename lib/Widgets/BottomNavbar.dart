import 'package:flutter/material.dart';
import 'package:netflixclone/screens/homescreen.dart';
import 'package:netflixclone/screens/newAndHot.dart';
import 'package:netflixclone/screens/search_screen.dart';

class Bottomnavbar extends StatelessWidget {
  const Bottomnavbar({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.black,
        bottomNavigationBar: Container(
          color: Colors.black,
          height: 90,
          child: const TabBar(
            tabs: [
              Tab(
                icon: Icon(Icons.home),
                text: "Home",
              ),
              Tab(
                icon: Icon(Icons.search),
                text: "Search",
              ),
              Tab(
                icon: Icon(Icons.local_fire_department),
                text: "New & Hot",
              ),
            ],
            indicatorColor: Colors.transparent,
            labelColor: Colors.white,
            unselectedLabelColor: Color(0xff999999),
          ),
        ),
        body: TabBarView(children:
          [
            Homescreen(),
            SearchScreen(),
            newAndHot()
          ]
        ),
      ),
    );
  }
}
