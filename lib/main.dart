import 'package:flutter/material.dart';
import 'package:demo_project/pages/home.dart';
import 'package:demo_project/pages/about.dart';
import 'package:demo_project/pages/productList.dart';
import 'package:demo_project/pages/login.dart';
import 'package:demo_project/lab5/HomeMoviePage.dart';
import 'package:demo_project/lab5/MovieDetailPage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/lab5_homemoviepage',

      routes: {
        '/lab5_homemoviepage' : (context) => const HomeMoviePage(),
        '/product_list': (context) => const ProductListPage(),
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/about': (context) => const AboutPage(),
      },
    );
  }
}
