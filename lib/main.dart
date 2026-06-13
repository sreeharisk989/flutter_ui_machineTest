import 'package:flutter/material.dart';
import 'package:flutter_ui_application/screen/login.dart';
import 'package:flutter_ui_application/screen/product.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: LoginPage(),
      initialRoute: '/',
      routes: {'/products': (context) => const Products()},
    );
  }
}
