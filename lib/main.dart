import 'package:flutter/material.dart';

void main() {
  runApp(MyApp(null));
}
class MyApp extends StatelessWidget{
  MyApp(Key ? key) : super(key:key);
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      title: 'My first app',
      home: Scaffold(
        appBar: AppBar(
          title: Text('App bar'),
          backgroundColor: Colors.pink[200],
        ),
        body: Text('Hello flutter'),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

