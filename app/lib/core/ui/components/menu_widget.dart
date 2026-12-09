import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tunify_app/constants.dart';

class MenuWidget extends StatefulWidget {
  static int currentPageIndex = 0;

   MenuWidget({super.key});

  @override
  State<MenuWidget> createState() => _MenuWidgetState();
}

class _MenuWidgetState extends State<MenuWidget> {

  changePage(BuildContext context, int index) {
    GoRouter router = GoRouter.of(context);
    setState(() {
     MenuWidget.currentPageIndex = index;
    });
    switch(index) {
      case 0:
        router.go('/home');
        break;
      
      case 1:
        router.go('/search');
        break;
      
      case 2:
        router.go('/favorites');
        break;
    }
  }
  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      backgroundColor: menuColor,
      onDestinationSelected: (int index) {
        changePage(context, index);
      },
      indicatorColor: accentColor,
      selectedIndex: MenuWidget.currentPageIndex,
      destinations: const <Widget>[
        NavigationDestination(
          selectedIcon: Icon(Icons.home, color: Colors.white,),
          icon: Icon(Icons.home_outlined),
          label: 'Home',
        ),
        NavigationDestination(
          selectedIcon: Icon(Icons.search, color: Colors.white,),
          icon: Icon(Icons.search_outlined),
          label: 'Search',
        ),
        NavigationDestination(
          selectedIcon: Icon(Icons.library_music, color: Colors.white,),
          icon: Icon(Icons.library_music_outlined),
          label: 'La tua libreria',
        ),
      ],
    );
  }
}
