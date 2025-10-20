import 'package:chat_app/services/auth/auth_services.dart';
import 'package:chat_app/components/My_button.dart';
import 'package:chat_app/components/My_text_field.dart';
import 'package:flutter/material.dart';


class RegisterPage extends StatefulWidget {
  final Function()? onTap;
  const RegisterPage({
    super.key,
    required this.onTap
    
    });

  
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  void register(context)async{
    if(passswordController.text == confirmPasswordController.text){
      try{
        await AuthServices().signUpWithEmailandPassword(
          emailController.text,
          passswordController.text);
      }catch (e){
      showDialog(
      context: context, 
      builder: (context) => AlertDialog(
      title: Text(e.toString()),
      ),
    );
      }
    }else{
      showDialog(context: context, 
      builder: (context) => AlertDialog(
      title: Text("password dont match"),
      ),
    );
    }
  }



  TextEditingController emailController = TextEditingController();
  TextEditingController passswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  @override
   Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(
                height: 150,
              ),
              Icon(
              Icons.message ,
              size: 100,
              color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(
                height: 50,
              ),
              Text(
                "Let's create an account for you",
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
                height: 10,
              ),
        
              MyTextField(
                controller: confirmPasswordController, 
                text: "Confirm pasword", 
                obscureText: true,
                ),
                const SizedBox(
                  height: 25,
                ),
                MyButton(
                  onTap:() => register(context),
                  text: "Register"
                ),
                const SizedBox(
                  height: 25,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already a member?",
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
                        "Login Now",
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
      ),
    );
  }
}