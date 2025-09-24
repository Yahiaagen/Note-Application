import 'package:flutter/material.dart';
import 'package:note_app/Srean/Not_Page.dart';

void main(){
  runApp(myApp());
}
class myApp extends StatelessWidget {
  const myApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: NotPage(),
      ),
    );
  }
}
