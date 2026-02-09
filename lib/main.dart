import 'package:flutter/material.dart';
import 'package:session_1/home_screen.dart';
import 'package:session_1/title_widget.dart';

import 'Home_grideWidget.dart';
import 'login_page.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner:false,
    initialRoute:"login",
    routes:{LoginPage.routeName:(context)=>LoginPage(),
    HomeScreen.routeName:(context)=>HomeScreen()},),
  );
}
