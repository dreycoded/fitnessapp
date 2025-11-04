import 'package:flutter/material.dart';
import 'package:fitnessapp/screens/workout_entry_screen.dart';


class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Fitness Recorder'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            //Navigate to workoutEntry screen
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const WorkoutEntryScreen()),
            );
          }, 
          child: const Text('Add New Workout'),
      ),
      ));
  }
}