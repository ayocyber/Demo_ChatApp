import 'package:chat_app/Pages/themes/dark_mode.dart';
import 'package:chat_app/Pages/themes/light_mode.dart';
import 'package:flutter/material.dart';


class ThemeProvider extends ChangeNotifier {
  ThemeData _themeData = lightMode;

  ThemeData get  themeData => _themeData;  

  bool get isDarkmode => _themeData == darkMode;

  set themeData(ThemeData themeData){
    _themeData = themeData;
    notifyListeners();
  }

  void toggleTheme(){
    if(_themeData == darkMode){
      _themeData = lightMode;
    } else {
      _themeData = darkMode;
    }
    notifyListeners();  
  }

}