import 'package:flutter/material.dart';
import 'package:travel_app/screens/filtrs_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  Widget buildListTitle(String title, IconData icon, VoidCallback onTapLink) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue[400], size: 25),
      title: Text(
        title,
        style: TextStyle(
          color: Colors.black,
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
      ),
      onTap: onTapLink,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            height: 100,
            width: double.infinity,
            padding: EdgeInsets.only(top: 40),
            alignment: Alignment.center,
            child: Text(
              'دليلك السياحي',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ),
          SizedBox(height: 20),
          buildListTitle(
            'الرحلات', 
            Icons.card_travel, 
            () {
            Navigator.of(context).pushReplacementNamed('/');
          }),
          buildListTitle(
            'الفلترة', 
            Icons.filter_list, 
            () {
            Navigator.of(context).pushReplacementNamed(FiltrsScreen.screenRoute);
          }),
        ],
      ),
    );
  }
}
