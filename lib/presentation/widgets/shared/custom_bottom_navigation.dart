import 'package:flutter/material.dart';

class CustomBottomNavigation extends StatelessWidget {

  const CustomBottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      elevation: 0, //* No crea una elevación en la parte superior de barra
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_max),
          label: 'Inicio'     
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.label_outline),
          label: 'Categorías'
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.favorite_outline),
          label: 'Favoritos'
        )
      ],      
    );
  }
}