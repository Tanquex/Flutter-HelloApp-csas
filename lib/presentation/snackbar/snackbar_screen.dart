import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SnackbarScreen extends StatelessWidget {
  static final String name='Snackbar';
  const SnackbarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Snackbar  Dialogos')
      ),
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(
              onPressed: () {
                showAboutDialog(context: context,
                applicationIcon: Icon(Icons.access_alarm),
                applicationVersion: '1.0',
                applicationName: 'Flutter App',
                children:[
                  Text('Aliqua deserunt voluptate id et adipisicing tempor duis anim laboris ex ad Lorem voluptate.')
                ]
                );
              }, 
              child: Text('Licencias Usadas')
              ),
              SizedBox(height:10),

              FilledButton.tonal(
              onPressed: () => openDialog(context), 
              child: Text('Mostrar Dialogo')
              ),
              

          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed:()  => showCustomSnackbar(context),
        label: Text('Mostrar Snackbar'),
        icon: Icon(Icons.remove_red_eye_outlined),
        ),
    );
  }

  void openDialog(BuildContext context){
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        title: Text('Data'),
        content: Text('Anim ipsum quis ut amet.'),
        actions: [
          TextButton(onPressed: () => context.pop() , child: Text('Cancelar')),
          FilledButton(onPressed: ()  => context.pop() , child: Text('Aceptar'))
        ],
      ),
    );
  }

  void showCustomSnackbar(BuildContext context){

    ScaffoldMessenger.of(context).clearSnackBars();
    final snackbar=SnackBar(
      content: Text('Hola munod') ,
      action: SnackBarAction(label: 'ok',onPressed:(){}),
      duration: Duration(seconds: 2),
      );
    ScaffoldMessenger.of(context).showSnackBar(snackbar);
  }
}