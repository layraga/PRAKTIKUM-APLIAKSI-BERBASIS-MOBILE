import 'package:flutter/material.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Halaman Home', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const DetailPage(pesan: 'Halo dari Home (push)'),
                  ),
                );
              },
              child: const Text('Ke Detail (push)'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/detail',
                  arguments: {'pesan': 'Halo dari Home (pushNamed)'},
                );
              },
              child: const Text('Ke Detail (pushNamed)'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.pushNamed(context, '/result');
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(result?.toString() ?? 'Tidak ada data'),
                  ),
                );
              },
              child: const Text('Buka Result & Tunggu data'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const HomePage()),
                  (route) => false,
                );
              },
              child: const Text('Reset stack (contoh)'),
            ),
          ],
        ),
      ),
    );
  }
}