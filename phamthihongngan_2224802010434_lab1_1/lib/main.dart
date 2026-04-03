import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Variables
    var name = 'Srinivas';
    int age = 20;
    double height = 5.9;
    bool isAdult = age > 18 ? true : false;

    greet(name);

    List<String> friends = ['Bhanu', 'Amar', 'Amulya', 'Kiran', 'Sandeep'];

    Person person = Person(name, age, height);

    return Scaffold(
      appBar: AppBar(title: const Text("Lab 1 Flutter")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: $name"),
            Text("Age: $age"),
            Text("Height: $height"),

            const SizedBox(height: 20),

            Text(isAdult ? "$name is an adult" : "$name is not an adult"),

            const SizedBox(height: 20),

            const Text("Friends:"),

            ...friends.map((f) => Text("Hello $f")),

            const SizedBox(height: 20),

            Text(person.introduceText()),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                try {
                  int result = 10 ~/ 0;
                  print(result);
                } catch (e) {
                  print("Error: $e");
                }
              },
              child: const Text("Test Exception"),
            ),
          ],
        ),
      ),
    );
  }
}

void greet(String name) {
  print('Welcome to SDC, $name!');
}

class Person {
  String name;
  int age;
  double height;
  bool isAdult;

  Person(this.name, this.age, this.height) : isAdult = age > 18;

  String introduceText() {
    return "My name is $name, I am $age years old and height is $height";
  }
}
