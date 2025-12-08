import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register"), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Image.asset('assets/logo.png', height: 120),
              SizedBox(height:20),
              Text("Create Account", style: TextStyle(fontSize:28,fontWeight:FontWeight.bold)),
              SizedBox(height:20),
              TextField(decoration: InputDecoration(labelText:"Email", border: OutlineInputBorder())),
              SizedBox(height:15),
              TextField(obscureText:true, decoration: InputDecoration(labelText:"Password", border: OutlineInputBorder())),
              SizedBox(height:15),
              TextField(decoration: InputDecoration(labelText:"Phone Number", border: OutlineInputBorder())),
              SizedBox(height:20),
              Text("Or continue with"),
              SizedBox(height:10),
              Row(mainAxisAlignment: MainAxisAlignment.center, children:[
                Image.asset("assets/google.png", height:40),
                SizedBox(width:20),
                Image.asset("assets/apple.png", height:40),
              ]),
              SizedBox(height:25),
              SizedBox(width: double.infinity,
                child: ElevatedButton(onPressed:(){}, child: Text("Register"))),
              SizedBox(height:15),
              Row(mainAxisAlignment: MainAxisAlignment.center, children:[
                Text("Already have an account? "),
                GestureDetector(
                  onTap: ()=>Navigator.pop(context),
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
