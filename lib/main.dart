import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();

  }

class _CounterPageState extends State<CounterPage> {
  int angka = 0; // mulai dari 0

  void tambahAngka() {
    setState(() {
      angka++; // setiap klik tambah 1
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Counter Button"),
      ),
      body: Center(
        child: Text(
          "$angka",
          style: TextStyle(fontSize: 50),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        onPressed: tambahAngka,
        child: Icon(Icons.add, color:Colors.white, size: 30),
      ),
      floatingActionButtonLocation:
        FloatingActionButtonLocation.centerFloat,
    );
  }
}