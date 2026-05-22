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

  MenuItems(
  title: 'Tarjetas', 
  subtitle: 'Contenedor estilizado', 
  url: '/cards', 
  icon: Icons.credit_card),

  MenuItems(
  title: 'Progress Indicator', 
  subtitle: 'Generales y controlados', 
  url: '/progress', 
  icon: Icons.refresh_rounded),

  MenuItems(
  title: 'Snackbars y Dialogos', 
  subtitle: 'Indicadores en pantalla', 
  url: '/snackbars', 
  icon: Icons.check_box_outline_blank_outlined),

  MenuItems(
  title: 'Animated conteiner', 
  subtitle: 'Stateful widgets', 
  url: '/animated', 
  icon: Icons.check_box_outline_blank_outlined),

  MenuItems(
  title: 'Introduccion a la aplicacion', 
  subtitle: 'Turorial Introductorio', 
  url: '/tutorial', 
  icon: Icons.check_box_outline_blank_outlined),

  MenuItems(
  title: 'Cambiar tema ', 
  subtitle: 'Cambiar tema de la aplicacion ', 
  url: '/theme-changer', 
  icon: Icons.color_lens_outlined),

  MenuItems(
  title: 'Riverpod Counter ', 
  subtitle: 'Introduccion a riverpod ', 
  url: '/counter-riverpod', 
  icon: Icons.add),

];