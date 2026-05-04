import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_concept/provider/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Login Screen",
          style: TextStyle(fontSize: 30, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: "Email",
                icon: Icon(Icons.email),
                labelText: "Email",
              ),
            ),
            SizedBox(height: 10),
            Consumer<AuthProvider>(builder: (context,value,child){
              return TextFormField(
                controller: passwordController,
                obscureText: value.obsecure,
                decoration: InputDecoration(
                  hintText: "Password",
                  icon: Icon(Icons.password),
                  labelText: "Password",
                  suffix: InkWell(
                    onTap: () {
                      value.setObsecure();
                    },
                    child: value.obsecure
                        ? Icon(Icons.visibility_off_outlined)
                        : Icon(Icons.visibility),
                  ),
                ),
              );
            }),
            SizedBox(height: 50),
            Consumer<AuthProvider>(builder: (context,value,child){
              return InkWell(
                onTap: () {
                  value.login(
                    emailController.text.toString(),
                    passwordController.text.toString(),
                  );
                },
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.deepOrange,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: value.loading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text("Login", style: TextStyle(fontSize: 30,color: Colors.white)),
                  ),
                ),
              );
            })
          ],
        ),
      ),
    );
  }
}
