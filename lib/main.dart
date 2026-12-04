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
      body: Center(child: TextInputWidget()),
    );
    //return Text('HELLOOOO'); //You stopped here sebab pukul 2 pagi suda ni bos
    // ni video yang ko tgh tgk btw https://youtu.be/aqtCU7Nk9h4?list=PLzMcBGfZo4-knQWGK2IC49Q_5AnQrFpzv&t=653
  }
}

class TextInputWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<TextInputWidget> createState() => _TextInputWidgetState();
}

class _TextInputWidgetState extends State<TextInputWidget> {
  final controller = TextEditingController();
  String text = '';
  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  void changeText(text) {
    if (text == "fuck") {
      controller.clear();
      text = "No Cursing Allowed!";
    } else if (text == "shit") {
      controller.clear();
      text = "No Cursing Allowed!";
    }
    setState(() {
      this.text = text;
    });
    this.text = text;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        TextField(
          controller: this.controller,
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.message),
            labelText: 'Type a message: ',
          ),
          onChanged: (text) => this.changeText(text),
        ),
        Text(this.text),
      ],
    );
  }
}
