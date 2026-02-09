import 'package:flutter/material.dart';

class HomeGridewidget extends StatelessWidget {
  late String title;
  late String image;
  HomeGridewidget({required this.title, required this.image});


  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 2),
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Image.asset(image),
          Container(
            padding: EdgeInsets.all(8),
            margin: EdgeInsets.all(8),
            color: Color.fromARGB(100, 190, 100, 500),
            child: Text(
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              title,
            ),
          ),
        ],
      ),
    );
  }
}
