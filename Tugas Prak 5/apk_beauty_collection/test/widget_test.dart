// test/widget_test.dart

import 'package:flutter_test/flutter_test.dart';

// Import 'package:flutter/material.dart' DIHAPUS

// Pastikan import ini benar-benar mengarah ke file main.dart Anda.


void main() {
  testWidgets('Aplikasi memulai di Landing Screen', (WidgetTester tester) async {
    // Membangun aplikasi dengan kelas utama yang benar (BeautyCollectionApp)
    
    // Verifikasi Landing Screen
    expect(find.text('Beauty Collection'), findsOneWidget);
    expect(find.text('Lihat Inventaris'), findsOneWidget);

    // Cek navigasi ke ProductListScreen
    await tester.tap(find.text('Lihat Inventaris'));
    await tester.pumpAndSettle();

    // Verifikasi ProductListScreen
    expect(find.text('Cari produk...'), findsOneWidget); 
  });
}