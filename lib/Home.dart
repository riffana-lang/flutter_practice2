import 'package:flutter/material.dart';
import 'package:flutter_application_2/Login.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  void logout(BuildContext context) async { 
    SharedPreferences prefs = await SharedPreferences.getInstance(); 
    await prefs.clear(); 

    Navigator.pushReplacement( 
      context,
       MaterialPageRoute(builder: (context) =>  Login()), ); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 71, 123, 111),
      appBar: AppBar(title: Text('HOME'),
      backgroundColor: const Color.fromARGB(255, 246, 170, 143),
      actions: [
        IconButton(onPressed: ()=>logout(context), icon: Icon(Icons.logout_outlined))
      ],),
      body: Center(
        child: Text('WELCOME TO HOME PAGE ',
        style: TextStyle(fontSize: 20),),
      ),
    );
  }
}