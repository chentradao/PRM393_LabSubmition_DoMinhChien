import 'package:flutter/material.dart';

class HomePage extends StatelessWidget{
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: Icon(Icons.menu),
        ),
        body: Container(
          alignment: Alignment.center,
          child: Center(child: Text('this is home page body')),
        ),
        floatingActionButton: FloatingActionButton(onPressed: (){
          Navigator.pushReplacementNamed(context, '/login');
        },
          child: Icon(Icons.login),
        ),
      );
  }
}