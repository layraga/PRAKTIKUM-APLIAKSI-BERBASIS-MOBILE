import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final int counter;
  final String label;

  const DetailPage({
    super.key,
    required this.counter,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Page')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Label: $label',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 16),
            Text(
              'Counter: $counter',
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}