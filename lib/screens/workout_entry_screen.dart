import 'package:flutter/material.dart';

class WorkoutEntryScreen extends StatefulWidget {
  const WorkoutEntryScreen({super.key});

  @override
  State<WorkoutEntryScreen> createState() => _WorkoutEntryScreenState();
}

class _WorkoutEntryScreenState extends State<WorkoutEntryScreen> {
  //Controllers to receive user input
  final TextEditingController _exerciseController =TextEditingController();
  final TextEditingController _setController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _repController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add new workout..'),
        backgroundColor: Colors.black,
      ),
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          const Text(
            'Record your workout',
            style: TextStyle(color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20.0),
          //Exercise Name
           _buildTextField('Exercise Name', _exerciseController),
           //Weight
            _buildTextField('Weight (kg)', _weightController, inputType: TextInputType.number),
          //Reps
          _buildTextField('Reps', _repController, inputType: TextInputType.number),
          //Sets
          _buildTextField('Sets', _setController, inputType: TextInputType.number),
         ],
         ),
         ),
          );
  }
  
  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    TextInputType inputType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextField(
        controller: controller,
        keyboardType: inputType,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white24),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
        
