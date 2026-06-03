import 'package:flutter/material.dart';
import 'package:travel_app/screens/catogareys_screens.dart';
import 'package:travel_app/widget/app_drawer.dart';
import '../screens/category_trips_screen.dart';
import '../screens/favorits_screen.dart';
import '../models/trip.dart';

class TabsScreen extends StatefulWidget {
  // const TabsScreen({super.key});

  final List<Trip> favoriteTrip;

  TabsScreen(this.favoriteTrip);

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  void _selectScreen(int index) {
    setState(() {
      _selectedScreenIndex = index;
    });
  }

  int _selectedScreenIndex = 0;

  late List<Map<String, Object>> _screens;

  @override
  void initState() {
    _screens = [
    {'Screen': CatogareysScreens(), 'title': 'التصنيفات'},
    {'Screen': FavoritsScreen(widget.favoriteTrip), 'title': 'المفضلات'},
  ];
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(
        title: Text(_screens[_selectedScreenIndex]['title'] as String),
      ),
      body: _screens[_selectedScreenIndex]['Screen'] as Widget,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectScreen,

        backgroundColor: Colors.blue[400],
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.white,
        currentIndex: _selectedScreenIndex,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'التصنيفات',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'المفضلات'),
        ],
      ),
    );
  }
}
