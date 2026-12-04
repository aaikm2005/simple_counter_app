import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Awang's App",
      theme: ThemeData(
        primarySwatch: Colors.purple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // ni appbar
        title: Text(
          'My Home Page',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'Arial',
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 11, 93, 89),
      ),
      body: Row(children: <Widget>[TestWidget(), TestWidget(), TestWidget()]),
    );
    //return Text('HELLOOOO'); //You stopped here sebab pukul 2 pagi suda ni bos
    // ni video yang ko tgh tgk btw https://youtu.be/aqtCU7Nk9h4?list=PLzMcBGfZo4-knQWGK2IC49Q_5AnQrFpzv&t=653
  }
}

class TestWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text("Hello World!");
  }
}
