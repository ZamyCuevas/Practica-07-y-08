import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomButtonNavigationbar extends StatelessWidget {
  const CustomButtonNavigationbar({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtener la ruta actual para resaltar el botón correcto
    final String currentLocation = GoRouter.of(context).routeInformationProvider.value.uri.path;
    
    // Determinar el índice seleccionado basado en la ruta
    int selectedIndex = 0;
    if (currentLocation.startsWith('/series')) {
      selectedIndex = 1;
    } else if (currentLocation.startsWith('/favorites')) {
      selectedIndex = 2;
    }

    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: (index) {
        switch (index) {
          case 0:
            context.go('/'); // Navegar a inicio
            break;
          case 1:
            context.go('/series'); // Navegar a series
            break;
          case 2:
            // context.go('/favorites'); // Navegar a favoritos (futura implementación)
            break;
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_max),
          label: 'Inicio'
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.tv),
          label: 'Series'
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_outlined),
          label: 'Favoritos'
        )
      ],
    );
  }
}