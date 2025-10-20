import 'package:chat_app/Pages/settings_page.dart';
import 'package:chat_app/services/auth/auth_services.dart';
import 'package:chat_app/components/My_drawer_tile.dart';
import 'package:flutter/material.dart';



class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});


  void logout()async{
    await AuthServices().signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
           DrawerHeader(
            child: Icon(
            Icons.message,
            size: 50,
            color: Theme.of(context).colorScheme.primary,
            )
            ),

            MyDrawerTile(
              icon: Icons.home, 
              text: "HOME",
              onTap: () {
                Navigator.pop(context);
              },
              ),

            MyDrawerTile(
              icon: Icons.settings, 
              text: "SETTEINGS",
              onTap: (){
               Navigator.pop(context);
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => SettingsPage(),
                  )
                  );
              },
              ),
            ],
          ),
            Padding(
              padding: const EdgeInsets.only(bottom: 25),
              child: MyDrawerTile(
                icon: Icons.logout, 
                text: "LOGOUT",
                onTap: logout,
                ),
            )
        ],
      ),
    );
  }
}