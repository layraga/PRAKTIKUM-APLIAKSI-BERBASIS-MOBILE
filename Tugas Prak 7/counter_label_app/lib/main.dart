import 'package:flutter/material.dart';
import 'detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter & Label',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  String _label = 'Hello';
  bool _isEmphasized = false;
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _label);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter & Label')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Label dengan format teks
            Text(
              _label,
              style: TextStyle(
                fontSize: 24,
                fontWeight: _isEmphasized ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const SizedBox(height: 8),

            // Counter
            Text('Counter: $_counter', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 12),

            // TextField untuk mengubah label
            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: 'Ubah label'),
              onChanged: (value) {
                setState(() {
                  _label = value;
                });
              },
            ),
            const SizedBox(height: 12),

            // Switch untuk menekankan label
            Row(
              children: [
                const Text('Tekankan label'),
                Switch(
                  value: _isEmphasized,
                  onChanged: (value) {
                    setState(() {
                      _isEmphasized = value;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Tombol increment dari child widget (callback)
            IncrementButton(onPressed: _incrementCounter),
            const SizedBox(height: 12),

            // Tombol navigasi ke halaman detail
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetailPage(counter: _counter, label: _label),
                  ),
                );
              },
              child: const Text("Buka Detail"),
            ),
          ],
        ),
      ),
    );
  }
}

// Child widget yang menerima callback dari parent
class IncrementButton extends StatelessWidget {
  final VoidCallback onPressed;

  const IncrementButton({required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: const Text("Tambah"),
    );
  }
}