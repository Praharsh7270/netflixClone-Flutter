import 'package:flutter/material.dart';
import 'package:netflixclone/models/UpcommingModel.dart';
import 'package:netflixclone/services/api_services.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  late Future<UpcommingModel> upcommingFuture;
  ApiServices apiServices = ApiServices();
  @override
  void initState(){
    super.initState();
    upcommingFuture = apiServices.getUpcommingModel();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          'assets/logo.png',
          width: 120,
          height: 70,

        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right:20),
            child: InkWell(
              onTap: () {},
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Icon(Icons.search, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(width: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Container(
              color: Colors.blue,
              height: 27,
              width: 25,
            ),
          ),
          const SizedBox(width: 20),
        ],
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      body: const SafeArea(
        child: Center(
          child: Text(
            "Hi I am home",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
      backgroundColor: Colors.black,
    );
  }
}
