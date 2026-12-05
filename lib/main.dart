import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Post {
  String body;
  String author;
  int likes = 0;
  int dislikes = 0;
  bool userLiked = false;
  bool userDisliked = false;

  Post(this.body, this.author);

  void dislikePost() {
    this.userDisliked = !this.userDisliked;
    if (this.userDisliked) {
      this.dislikes++;
    } else {
      this.dislikes--;
    }
  }

  void likePost() {
    this.userLiked = !this.userLiked;
    if (this.userLiked) {
      this.likes++;
    } else {
      this.likes--;
    }
  }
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

class MyHomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Post> post = [];

  void newPost(String text) {
    this.setState(() {
      post.add(new Post(text, "Awang"));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // ni appbar
        title: Text(
          'Awang Forum Page',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'Arial',
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 11, 93, 89),
      ),
      body: Column(
        children: <Widget>[
          Expanded(child: PostList(this.post)),
          TextInputWidget(this.newPost),
        ],
      ),
    );
    //return Text('HELLOOOO'); //You stopped here sebab pukul 2 pagi suda ni bos
    // ni video yang ko tgh tgk btw https://youtu.be/aqtCU7Nk9h4?list=PLzMcBGfZo4-knQWGK2IC49Q_5AnQrFpzv&t=653
  }
}

class TextInputWidget extends StatefulWidget {
  //const TextInputWidget({super.key});

  final Function(String) callback;

  TextInputWidget(this.callback);

  @override
  State<TextInputWidget> createState() => _TextInputWidgetState();
}

class _TextInputWidgetState extends State<TextInputWidget> {
  final controller = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  void click() {
    widget.callback(controller.text);
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: this.controller,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.message),
        suffixIcon: IconButton(
          icon: Icon(Icons.send),
          splashColor: Colors.tealAccent,
          tooltip: 'Send Message',
          onPressed: this.click,
        ),
        labelText: 'Type a message to be displayed: ',
        labelStyle: TextStyle(color: const Color.fromARGB(255, 134, 200, 167)),
        floatingLabelStyle: TextStyle(
          color: const Color.fromARGB(255, 11, 79, 78),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: const Color.fromARGB(255, 16, 118, 116),
            width: 5.0,
          ),
        ),
      ),
    );
  }
}

class PostList extends StatefulWidget {
  //const new({super.key});

  final List<Post> listItems;

  PostList(this.listItems);

  @override
  _PostListState createState() => _PostListState();
}

class _PostListState extends State<PostList> {
  void dislike(Function callback) {
    this.setState(() {
      callback();
    });
  }

  void like(Function callback) {
    this.setState(() {
      callback();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: this.widget.listItems.length,
      itemBuilder: (context, index) {
        var post = this.widget.listItems[index];
        return Card(
          child: Row(
            children: <Widget>[
              Expanded(
                child: ListTile(
                  title: Text(post.body),
                  subtitle: Text(post.author),
                ),
              ),
              Row(
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Text(
                      post.likes.toString(),
                      style: TextStyle(
                        color: const Color.fromARGB(255, 11, 79, 78),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.thumb_up),
                    onPressed: () => this.like(post.likePost),
                    color: post.userLiked
                        ? const Color.fromARGB(255, 10, 180, 30)
                        : Colors.grey,
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(0, 0, 10, 0),
                    child: Text(
                      post.dislikes.toString(),
                      style: TextStyle(
                        color: const Color.fromARGB(255, 11, 79, 78),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.thumb_down),
                    onPressed: () => this.dislike(post.dislikePost),
                    color: post.userDisliked
                        ? const Color.fromARGB(255, 220, 20, 20)
                        : Colors.grey,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
