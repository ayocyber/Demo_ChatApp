import 'package:flutter/material.dart';



class MyDrawerTile extends StatelessWidget {
  final IconData icon;
  final String text;
  final Function()? onTap;
  const MyDrawerTile({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap
    });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        child: Padding(
          padding: const EdgeInsets.only(left: 25),
          child: ListTile(
            leading: Icon(
            icon,
            color: Theme.of(context).colorScheme.primary,
            ),
            title: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
            ),          
          ),
        ),
      ),
    );
  }
}