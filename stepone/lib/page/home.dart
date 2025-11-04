import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 16, 4, 78),
        centerTitle: true,
        title: Text(
          "hello world",
          
          style: TextStyle(
            
            fontSize: 30,
            color: const Color.fromARGB(255, 238, 217, 26),
            fontWeight: FontWeight.bold,
           
            

          ),
      
        ),

      ),
      body: Center(
        child: Text("Hellow world",
        style: TextStyle(
          fontFamily: "Quicksand",
          fontSize: 50

        ),),
      ),
    );
  }
}
