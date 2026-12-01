import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:auth_sqflite/main.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    // Hapus file database lama sebelum test berjalan agar tidak bentrok UNIQUE email
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'auth_app.db');
    await deleteDatabase(path);
  });

  testWidgets('Alur lengkap: Validasi Login, Register akun baru, lalu Login berhasil',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.widgetWithText(AppBar, 'Login'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Masuk'), findsOneWidget);

    // 1. Uji validasi kosong
    await tester.tap(find.widgetWithText(ElevatedButton, 'Masuk'));
    await tester.pump();
    expect(find.text('Email wajib diisi'), findsOneWidget);
    expect(find.text('Password wajib diisi'), findsOneWidget);

    // 2. Pindah ke halaman Register
    await tester.tap(find.text('Belum punya akun? Daftar di sini'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppBar, 'Register Akun'), findsOneWidget);

    // 3. Isi form Register
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nama Lengkap'),
      'Dewangga',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'dewangga@test.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'rahasia123',
    );

    // Jalankan proses simpan SQLite menggunakan runAsync agar tidak diblokir fakeAsync
    await tester.runAsync(() async {
      await tester.tap(find.widgetWithText(ElevatedButton, 'Daftar'));
      await Future.delayed(const Duration(milliseconds: 500));
    });
    await tester.pumpAndSettle();

    // 4. Pastikan kembali ke halaman Login
    expect(find.widgetWithText(AppBar, 'Login'), findsOneWidget);

    // 5. Login menggunakan akun yang baru didaftarkan
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'dewangga@test.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'rahasia123',
    );

    await tester.runAsync(() async {
      await tester.tap(find.widgetWithText(ElevatedButton, 'Masuk'));
      await Future.delayed(const Duration(milliseconds: 500));
    });
    await tester.pumpAndSettle();

    // 6. Pastikan masuk ke Dashboard
    expect(find.widgetWithText(AppBar, 'Dashboard'), findsOneWidget);
    expect(find.text('Selamat datang, Dewangga!'), findsOneWidget);
  });
}