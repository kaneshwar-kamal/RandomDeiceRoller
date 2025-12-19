import 'package:flutter/material.dart';

class styledText extends StatelessWidget{

  const styledText(this.text, this.Usercolor,{super.key});
  final String text;
  final Color Usercolor;
  //final Color shadowColor;

  @override
  Widget build(context){
    return Text(
      text,
      style: TextStyle(
        //shadows: [Shadow(color: shadowColor, blurRadius: 10)],
        color: Usercolor,
        fontSize: 30.4,
      ),
    );
  }
}