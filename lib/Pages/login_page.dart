import 'package:chat_app/services/auth/auth_services.dart';
import 'package:chat_app/components/My_button.dart';
import 'package:chat_app/components/My_text_field.dart';
import 'package:flutter/material.dart';


class LoginPage extends StatefulWidget {
  final Function()? onTap;
  const LoginPage({
    super.key,
    required this.onTap
    });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passswordController = TextEditingController();


 


  void login( context) async{
  try{
   await AuthServices().
   signInWithEmailAndPasswword(
    emailController.text, passswordController.text
    );
    if(!mounted) return;
  } catch(e){
    if(!mounted) return;  
    showDialog(context: context, 
    builder: (context) => AlertDialog(
      title: Text(e.toString()),
    ),);
  }   
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
            Icons.message ,
            size: 100,
            color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(
              height: 50,
            ),
            Text(
              "Welcome back, you've been missed!",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary
              ),
            ),
            const SizedBox(
              height: 25,
            ),
            MyTextField(
              text: "Email",
              controller: emailController,
              obscureText: false,
            ),
            const SizedBox(
              height: 10,
            ),
            MyTextField(
              controller: passswordController, 
              text: "Password", 
              obscureText: true,
              ),
              const SizedBox(
                height: 25,
              ),
              MyButton(
                onTap: ()=>login(context),
                text: "Login"
              ),
              const SizedBox(
                height: 25,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Not a member?",
                    style: TextStyle(
                      color: Theme.of(context).primaryColor
                    ),
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  GestureDetector(
                    onTap: widget.onTap,
                    child: Text(
                      "Register Now",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary
                      ),
                    ),
                  )
                ],
              )
          ],
        ),
      ),
    );
  }
}