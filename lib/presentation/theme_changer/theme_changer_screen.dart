import 'package:flutter/material.dart';
import 'package:hello_app/config/theme/app_theme.dart';

class ThemeChangerScreen extends StatelessWidget {
  static final String name='Theme Changer';
  const ThemeChangerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Theme Changer'),
        actions: [
          IconButton(onPressed: () {} ,
          icon:Icon(Icons.dark_mode)
          )
        ],
      ),
      body:ListView.builder(
        itemCount: colorList.length,
        itemBuilder: (context, index) {
          final color=colorList[index];
          return RadioListTile(
            title:Text('Color', style: TextStyle(color: color)),
            subtitle: Text('Vlaor'),
            activeColor: Colors.blue,
            value: index,
            
            );
        },
      )
    );
  }
}

//! git commit -m "add: Se agrega la pantalla: Snackbar, animated, introduccion y temas "