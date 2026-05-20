import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ButtonsScreen extends StatelessWidget {

  static const String name = "button-screen";
  
  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Botones'),
        
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: Text('Regresar'),
        icon: Icon(Icons.arrow_back),
        onPressed: () => context.pop()
      ),
      body: _ButtonsView(),
    );
  }
}

class _ButtonsView extends StatelessWidget {
  const _ButtonsView();

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      child: Wrap(
        spacing: 10,
        alignment: WrapAlignment.center,
        children: [
          ElevatedButton(onPressed: (){}, child: Text('Elevated')),
          ElevatedButton(onPressed: null, child: Text('Elevated Disabled')),

          ElevatedButton.icon(onPressed: (){}, 
          label: Text('Elevated Icon'),
          icon: Icon(Icons.access_alarm_outlined)
          ),

          FilledButton(onPressed: () {}, child: Text('Field')),
          FilledButton.icon(onPressed: () {}, label: Text('Filled Icon'), icon: Icon(Icons.terminal)),

          OutlinedButton(onPressed: () {}, child: Text('Outlined')),
          OutlinedButton.icon(onPressed: () {}, label: Text('Outlined Icon'), icon: Icon(Icons.accessibility_new)),

          TextButton(onPressed: (){}, child: Text('text button')),
          TextButton.icon(onPressed: () { }, 
          label: Text('Text icon'), 
          icon: Icon(Icons.account_balance_outlined)
          ),

          IconButton(onPressed: () { }, icon: Icon(Icons.add_box_outlined)),
          IconButton(onPressed: () { }, icon: Icon(Icons.add_box_outlined), 
          style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(colors.primary), iconColor: WidgetStatePropertyAll(Colors.white)) , 
          ),

          
          
        ],
      ),
      )
    );
  }
}