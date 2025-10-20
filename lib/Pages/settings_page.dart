import 'package:chat_app/Pages/themes/theme_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("SETTINGS"),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),

      body: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(8)
        ),
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.symmetric(horizontal: 25 , vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Dark Mode"
            ),
            CupertinoSwitch(
              value: Provider.of<ThemeProvider>(context).isDarkmode, 
              onChanged: (value) => Provider.of<ThemeProvider>(context , listen: false).toggleTheme(),),
          ],
        ),
      ),
    );
  }
}