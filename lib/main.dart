import 'package:flutter/material.dart';
import 'package:grocery_app/auth/login.dart';
import 'package:grocery_app/intro.dart';
import 'package:grocery_app/items.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     debugShowCheckedModeBanner: false, // removes debug banner
     //title: 'My First App',
        home: const IntroWidget(), 
         routes: {
     "intro" : (context) => IntroWidget(),
     "login" : (context) => Login(),
     "items" : (context) => Items(),
    //"home" : (context) => Home(),

  },
    );
    
}
}
