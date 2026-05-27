import 'package:flutter/material.dart';

class RiverpoodScreen extends StatelessWidget {
  static final String name='Riverpood';
  const RiverpoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Riverpood')
      ),
      body:Placeholder()
    );
  }
}