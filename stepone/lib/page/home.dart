import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 16, 4, 78),
        centerTitle: true,
        title: const Text(
          "Personal Card",
          style: TextStyle(
            fontSize: 30,
            color: Color.fromARGB(255, 238, 217, 26),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(50),
          width: 350,
          height: 500,
          padding: const EdgeInsets.all(30.0),
          decoration: BoxDecoration(
            color: Colors.yellow[300],
            borderRadius: const BorderRadius.all(Radius.circular(20.0)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3),
              ),
            ],
          ),

          // Outer Column
          child: Column(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center, // 👈 outer stays centered
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage("assets/images/profile.JPG"),
              ),
              const SizedBox(height: 20),

              const Text(
                "Name: Santhosh Kumar",
                style: TextStyle(
                  fontFamily: "Quicksand",
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),

              const Divider(height: 20),

              // Inner column - left aligned content 👇
              Column(
                crossAxisAlignment: CrossAxisAlignment.start, // 👈 inner column aligns left
                children: const [
                  Text(
                    "Phone number: 1442235235",
                    style: TextStyle(
                      fontFamily: "Quicksand",
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Email: santhosh@example.com",
                    style: TextStyle(
                      fontFamily: "Quicksand",
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
