import 'package:fitnessapp/screens/homescreen.dart';
import 'package:fitnessapp/screens/progress_screen.dart';
import 'package:fitnessapp/screens/workout_entry_screen.dart';
import 'package:flutter/material.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int _selectedIndex = 0; //Keeps track of which tab is active

//List of screens to show based on selected index
  final List<Widget> _screens = [
    Homescreen(),
    WorkoutEntryScreen(),
    ProgressScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',        
          ),
          BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Log Workout',  
          ),
          BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Progress',  
          ),
      ],
      currentIndex: _selectedIndex,
        selectedItemColor: Colors.amber[800],
        onTap: _onItemTapped,),
    );
  }
}