import 'package:flutter/material.dart';

class MenuItems {
  final String title;
  final String subtitle;
  final String url;
  final IconData icon;

  const MenuItems({
    required this.title,
    required this.subtitle,
    required this.url,
    required this.icon
  });

}

const appMenuItems=<MenuItems>[
  MenuItems(title: 'Botones', 
  subtitle: 'Varios Botones Fluter', 
  url: '/buttons', 
  icon: Icons.smart_button_rounded),

  MenuItems(title: 'Tarjetas', 
  subtitle: 'Contenedor estilizado', 
  url: '/cards', 
  icon: Icons.credit_card),

];