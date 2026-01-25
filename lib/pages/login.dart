import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.red[50],
          title: Center(
            child: Text(
              'Login page',
              style: TextStyle(color: Colors.black54, fontSize: 20),
            ),
          ),
          leading: Icon(Icons.menu),
        ),
        //body: Center(child:Text('Count:$count',style:TextStyle(color: Colors.black54,fontStyle: FontStyle.italic,fontSize: 50))),
          body: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              image: DecorationImage(
                opacity: 0.8,
                image: NetworkImage('https://wallpapers.com/images/hd/cute-cat-eyes-profile-picture-uq3edzmg1guze2hh.jpg'),
                fit: BoxFit.contain,
              ),
            ),
            child: MyCol(),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/home');
            },
            child: Icon(Icons.login),
          ),
        backgroundColor: Colors.red[100]
      );
  }
}

class MyContainer extends StatelessWidget {
  final String content;
  const MyContainer({this.content="",super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.black,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        width: 100,
        height: 100,
        child: Center(
          child: Text(
            content,
            style: TextStyle(
              color: Colors.black54,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      ),
    );
  }
}
class MyRow extends StatelessWidget{
  const MyRow({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        MyContainer(content:'row 1'),
        MyContainer(content:'row 2'),
        MyContainer(content:'row 3')
      ],
    );
  }
}
class MyCol extends StatelessWidget{
  const MyCol({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 20,
      children: [
        BackgroundContainer2(),
        BackgroundContainer2()
      ],
    );
  }
}

class BackgroundContainer1 extends StatelessWidget{
  const BackgroundContainer1({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 300,
        height: 400,
        decoration: BoxDecoration(
          border: Border.all(width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Image.network('https://tse1.explicit.bing.net/th/id/OIP.W-MPFki5lgKNSkDFSrxKcgHaHi?w=640&h=652&rs=1&pid=ImgDetMain&o=7&rm=3',fit: BoxFit.fill,),
      ),
    );
  }
}
class BackgroundContainer2 extends StatelessWidget{
  const BackgroundContainer2({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
      ),
      child: TextFormField(),
    );
  }
}
class MyStack extends StatelessWidget{
  const MyStack({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [ Opacity(opacity: 0.2,child: BackgroundContainer1()),Opacity(opacity: 0.5,child: Center(child: MyCol())),],
    );
  }
}