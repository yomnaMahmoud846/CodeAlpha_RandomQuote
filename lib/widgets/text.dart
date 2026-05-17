import 'package:flutter/material.dart';

class Textt extends StatelessWidget {
  final String text;
  final double? size;
  final FontWeight? fontwight;
  final Color ?color;
  const Textt({super.key, required this.text,  this.size,  this.fontwight,  this.color});

  @override
  Widget build(BuildContext context) {
    return Text(text,style: TextStyle(fontSize: size,fontWeight: fontwight,color: color),);
  }
}
