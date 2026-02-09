import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  static const String routeName='login';
 LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor:Colors.blue,
        title: Text("Login Page"),
      ),
body: Center(child: ElevatedButton(onPressed: (){
  Navigator.of(context).pushReplacementNamed('homeScreen');
}, child: Text("Login"))),
    );
  }
}
