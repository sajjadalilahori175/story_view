import 'package:flutter/material.dart';
import 'package:story_view_flutter/story_view_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Story View',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const MyHomePage());
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Status"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 20,
          ),
          GestureDetector(
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const StoryViewPage(),
                )),
            child: Container(
              margin: const EdgeInsets.only(left: 20),
              height: 70,
              width: 70,
              decoration:
                  const BoxDecoration(shape: BoxShape.circle, color: Colors.grey),
              child: const Center(
                child: Icon(Icons.person_3,size: 50,),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
