import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:local_json_used/HomePage.dart';

void main(){
  runApp(const MyApp());
}
class MyApp extends StatelessWidget{
  const MyApp({super.key});
  Widget build(BuildContext context){
    return MaterialApp(
      title:"MY json Loader",
      debugShowCheckedModeBanner: false,
      home: Homepage(),

    );
  }

}