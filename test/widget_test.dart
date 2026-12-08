import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:belajarflutter/main.dart';
import 'package:belajarflutter/model/login.dart';
import 'package:belajarflutter/model/produk.dart';
import 'package:belajarflutter/model/registrasi.dart';
import 'package:belajarflutter/ui/produk_detail.dart';
import 'package:belajarflutter/ui/produk_form.dart';
import 'package:belajarflutter/ui/registrasi_page.dart';

void main() {
  group('Modul 4 Models Test', () {
    test('Produk.fromJson and toJson test', () {
      final json = {
        'id': 1,
        'kode_produk': 'A001',
        'nama_produk': 'Kamera',
        'harga': 5000000,
      };

      final produk = Produk.fromJson(json);
      expect(produk.id, 1);
      expect(produk.kodeProduk, 'A001');
      expect(produk.namaProduk, 'Kamera');
      expect(produk.hargaProduk, 5000000);

      final outJson = produk.toJson();
      expect(outJson['kode_produk'], 'A001');
      expect(outJson['harga'], 5000000);
    });

    test('Login.fromJson parsing test', () {
      final json = {
        'code': 200,
        'status': true,
        'data': {
          'token': 'test_token_123',
          'user': {'id': 1, 'email': 'admin@admin.com'}
        }
      };

      final login = Login.fromJson(json);
      expect(login.code, 200);
      expect(login.status, true);
      expect(login.token, 'test_token_123');
      expect(login.userID, 1);
      expect(login.userEmail, 'admin@admin.com');
      expect(login.message, isNull);
    });

    test('Login.fromJson parsing test when login fails with String data', () {
      final json = {
        'code': 400,
        'status': false,
        'data': 'Email tidak ditemukan',
      };

      final login = Login.fromJson(json);
      expect(login.code, 400);
      expect(login.status, false);
      expect(login.token, isNull);
      expect(login.userID, isNull);
      expect(login.userEmail, isNull);
      expect(login.message, 'Email tidak ditemukan');
    });

    test('Registrasi.fromJson parsing test', () {
      final json = {
        'code': 200,
        'status': true,
        'data': 'Registrasi Berhasil',
      };

      final reg = Registrasi.fromJson(json);
      expect(reg.code, 200);
      expect(reg.status, true);
      expect(reg.data, 'Registrasi Berhasil');
    });
  });

  group('Modul 4 UI Widgets Test', () {
    testWidgets('MyApp menampilkan halaman LoginPage', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MyApp());

      expect(find.text('Login'), findsNWidgets(2)); // AppBar dan Tombol
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(find.text('Registrasi'), findsOneWidget);
    });

    testWidgets('RegistrasiPage validasi form', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(
        home: RegistrasiPage(),
      ));

      expect(find.text('Registrasi'), findsNWidgets(2)); // AppBar & Button

      // Tap registrasi button with empty fields
      await tester.tap(find.widgetWithText(ElevatedButton, 'Registrasi'));
      await tester.pump();

      expect(find.text('Nama harus diisi minimal 3 karakter'), findsOneWidget);
      expect(find.text('Email harus diisi'), findsOneWidget);
      expect(find.text('Password harus diisi minimal 6 karakter'), findsOneWidget);
    });

    testWidgets('ProdukDetail menampilkan kode, nama, harga, dan tombol aksi', (
      WidgetTester tester,
    ) async {
      final produk = Produk(
        id: 1,
        kodeProduk: 'A001',
        namaProduk: 'Kamera',
        hargaProduk: 5000000,
      );

      await tester.pumpWidget(MaterialApp(
        home: ProdukDetail(produk: produk),
      ));

      expect(find.text('Detail Produk'), findsOneWidget);
      expect(find.text('Kode : A001'), findsOneWidget);
      expect(find.text('Nama : Kamera'), findsOneWidget);
      expect(find.text('Harga : Rp. 5000000'), findsOneWidget);
      expect(find.text('EDIT'), findsOneWidget);
      expect(find.text('DELETE'), findsOneWidget);
    });

    testWidgets('ProdukForm mode tambah', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(
        home: ProdukForm(),
      ));

      expect(find.text('Tambah Produk'), findsOneWidget);
      expect(find.text('Simpan'), findsOneWidget);
    });

    testWidgets('ProdukForm mode ubah', (
      WidgetTester tester,
    ) async {
      final produk = Produk(
        id: 1,
        kodeProduk: 'A001',
        namaProduk: 'Kamera',
        hargaProduk: 5000000,
      );

      await tester.pumpWidget(MaterialApp(
        home: ProdukForm(produk: produk),
      ));

      expect(find.text('UBAH PRODUK'), findsOneWidget);
      expect(find.text('UBAH'), findsOneWidget);
      expect(find.text('A001'), findsOneWidget);
      expect(find.text('Kamera'), findsOneWidget);
      expect(find.text('5000000'), findsOneWidget);
    });
  });
}
