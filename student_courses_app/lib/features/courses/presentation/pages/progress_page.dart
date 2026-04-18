import 'package:flutter/material.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(
            Icons.bar_chart,
            size: 90,
            color: Colors.blue,
          ),
          SizedBox(height: 20),
          Text(
            'Progreso general del estudiante',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          CircularProgressIndicator(
            value: 0.7,
            strokeWidth: 8,
          ),
          SizedBox(height: 20),
          Text(
            '70% completado',
            style: TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}