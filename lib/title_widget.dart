import 'package:flutter/material.dart';

class TitleWidget extends StatelessWidget {
late String title;
TitleWidget({required this.title});
  @override
  Widget build(BuildContext context) {
    return Expanded(flex: 1,
    child: Container(


color: Colors.purple,child: Text(textAlign:TextAlign.center,
title,style: TextStyle(color:Colors.white ,
fontSize: 22,fontWeight: FontWeight.bold),
),
),
);
  }
}
