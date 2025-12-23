import 'package:flutter/material.dart';
import 'package:flutter_application_2/Home.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final username=TextEditingController();
  final password=TextEditingController();


  @override
  void initState(){
    super.initState();
    chechLogin();

  }
  void chechLogin() async{
    SharedPreferences prefs= await SharedPreferences.getInstance();
   bool?isLogged=prefs.getBool('isLogged');

   if(isLogged==true){
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context)=>Home()),
       );
   }
  }
  void login()async{
    if(username.text=='rifana' && password.text=='12345'){
      SharedPreferences prefs=await SharedPreferences.getInstance();
      await prefs.setBool('isLogged', true);

      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(builder: (context)=>Home()),
        );
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('invalid login'),
        ));
    }
  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 252, 255, 227),
      appBar: AppBar(title: Text('login'),backgroundColor: const Color.fromARGB(255, 123, 147, 159),),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: username,
              decoration: InputDecoration(
                labelText: 'username'
              ),
            ),
            SizedBox(height: 20),

            TextField(
              controller: password,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'password',
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: login,
               child: Text('LOGIN'),),
          ],
        ),),
    );
  }
}