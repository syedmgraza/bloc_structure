import 'package:bloc_example1/pages/home/ui/home_page.dart';
import 'package:flutter/material.dart';

void main()=>runApp(MyApp());

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
     return MaterialApp(
       title: 'Bloc Example 1',
       debugShowCheckedModeBanner: false,
       home: HomePage(),
     );
  }


}