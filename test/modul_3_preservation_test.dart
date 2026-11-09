import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:belajarflutter/about_page.dart';
import 'package:belajarflutter/home_page.dart';
import 'package:belajarflutter/login_page.dart' as modul3;
import 'package:belajarflutter/sidemenu.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Modul 3 Preservation Tests', () {
    testWidgets('Modul 3 LoginPage renders correctly', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: modul3.LoginPage(),
      ));

      expect(find.text('Login'), findsNWidgets(2));
      expect(find.text('Masukkan Username'), findsOneWidget);
      expect(find.text('Masukkan Password'), findsOneWidget);
    });

    testWidgets('Modul 3 HomePage renders correctly with username', (tester) async {
      SharedPreferences.setMockInitialValues({'username': 'admin'});

      await tester.pumpWidget(const MaterialApp(
        home: HomePage(),
      ));
      await tester.pumpAndSettle();

      expect(find.text('Home Page'), findsOneWidget);
      expect(find.text('Ini adalah halaman User admin'), findsOneWidget);
    });

    testWidgets('Modul 3 Sidemenu renders and navigates', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
          drawer: Sidemenu(),
        ),
      ));

      // Open drawer
      final scaffoldState = tester.state<ScaffoldState>(find.byType(Scaffold));
      scaffoldState.openDrawer();
      await tester.pumpAndSettle();

      expect(find.text('Sidemenu'), findsOneWidget);
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('About'), findsOneWidget);
    });

    testWidgets('Modul 3 AboutPage renders correctly', (tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: AboutPage(),
      ));

      expect(find.text('About Page'), findsOneWidget);
      expect(find.text('Ini adalah halaman About'), findsOneWidget);
    });
  });
}
