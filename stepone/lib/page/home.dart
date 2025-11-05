import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  var list = [];
  final myController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 197, 192, 192),
        title: const Text(
          "TODO LIST",
          style: TextStyle(
            fontFamily: "Quicksand",
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("All todo list ..."),
            const Divider(height: 20),
            // 👇 make ListView flexible
            Expanded(
              child: ListView(
                children: list.map((value) {
                  return CheckboxListTile(
                    title: Text(value.toString()),
                    value: false,
                    onChanged: (bool? newValue) {
                      setState(() {
                        list.remove(value);
                      });
                    },
                  );
                }).toList(),
              ),
            ),
            // 👇 SafeArea keeps the TextField visible above keyboard
            SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: myController,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Enter your task',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        if (myController.text.isNotEmpty) {
                          list.add(myController.text);
                          myController.clear();
                        }
                      });
                    },
                    child: const Text('Done'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
