
import 'package:flutter/material.dart';
import 'package:learn3/core/featuer/view/screens/posts_view.dart';

void main()=>runApp(App());
class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PostsView(),
    );
  }
}