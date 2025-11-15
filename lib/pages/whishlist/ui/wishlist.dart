import 'package:flutter/material.dart';

class WishList extends StatefulWidget{
  const WishList({super.key});


  @override
  _WishListState createState()=> _WishListState();

}

class _WishListState extends State<WishList>{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('WishList'),),
    );
  }

}