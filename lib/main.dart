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
        primarySwatch: Colors.teal,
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
  const TextInputWidget({super.key});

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
    if (text.toLowerCase() == "fuck" || text.toLowerCase() == "shit") {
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
        SizedBox(height: 20), //Gap between appbar and textfield
        SizedBox(
          width: 400,
          child: TextField(
            controller: this.controller,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.message),
              labelText: 'Type a message to be displayed: ',
              labelStyle: TextStyle(
                color: const Color.fromARGB(255, 134, 200, 167),
              ),
              floatingLabelStyle: TextStyle(
                color: const Color.fromARGB(255, 11, 79, 78),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: const Color.fromARGB(255, 16, 118, 116),
                  width: 5.0,
                ),
              ),
            ),
            onChanged: (text) => this.changeText(text),
          ),
        ),
        SizedBox(height: 10), //Gap between textfield and text
        Text(
          this.text,
          style: TextStyle(
            fontFamily: 'Times New Roman',
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
