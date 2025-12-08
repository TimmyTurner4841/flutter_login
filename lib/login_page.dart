import 'package:flutter/material.dart';
import 'register_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Image.asset('assets/logo.png', height: 120),
              SizedBox(height:20),
              Text("Login", style: TextStyle(fontSize:28,fontWeight:FontWeight.bold)),
              SizedBox(height:20),
              TextField(decoration: InputDecoration(labelText:"Username", border: OutlineInputBorder())),
              SizedBox(height:15),
              TextField(obscureText:true, decoration: InputDecoration(labelText:"Password", border: OutlineInputBorder())),
              SizedBox(height:20),
              SizedBox(width: double.infinity,
                child: ElevatedButton(onPressed:(){}, child: Text("Log in"))),
              SizedBox(height:15),
              Row(mainAxisAlignment: MainAxisAlignment.center, children:[
                Text("Don’t have an account? "),
                GestureDetector(
                  onTap: ()=>Navigator.push(context, MaterialPageRoute(builder: (_)=>RegisterPage())),
                  child: Text("Click here", style: TextStyle(color:Colors.blue,fontWeight:FontWeight.bold)),
                )
              ])
            ],
          ),
        ),
      ),
    );
  }
}
