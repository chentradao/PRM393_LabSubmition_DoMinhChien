import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
            appBar: AppBar(
              leading: IconButton(onPressed:(){}, icon: Icon(Icons.menu)),
              title: Center(child: Text('About me')),
              actions: [IconButton(onPressed: () {}, icon: Icon(Icons.search))],
              backgroundColor: Colors.green[200],
            ),
            bottomNavigationBar: BottomNavigationBar(backgroundColor: Colors.green[200]
                ,items: [BottomNavigationBarItem(icon: Icon(Icons.login),label: 'Login'),
                  BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home'),]),
            body: AboutImage()
      )
    );
  }
}

class AboutImage extends StatelessWidget{
  const AboutImage({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentGeometry.center,
      children: [
        Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            opacity: 0.8,
            image: NetworkImage('https://wallpapers.com/images/hd/cute-cat-eyes-profile-picture-uq3edzmg1guze2hh.jpg')),
          ),
        ),
        Positioned(
          child: SizedBox(
            width: 600,
            height: 350,
            child: Card(
              shadowColor: Colors.black,
              elevation: 50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [Expanded(
                        child: Text('This is my about',style: TextStyle(fontSize: 30,color: Colors.red[300]),
                        softWrap: true,
                        textAlign: TextAlign.center,),
                    ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(child: Text('Khi Tổng thống cứ nói về việc kiểm soát Greenland bằng cách này hay cách khác suốt cả tuần qua, cũng như tuyên bố rằng sẽ không thể chấp nhận việc Greenland không trở thành một phần của Mỹ, tôi cảm thấy mình cần phải đưa ra tuyên bố rằng những người Cộng hòa không đồng tình với điều đó", Don Bacon, nghị sĩ Cộng hòa đến từ bang Nebraska, phát biểu trong cuộc phỏng vấn tuần trước ',
                      softWrap: true,
                      textAlign: TextAlign.center,),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        )
      ]
    );
  }
}