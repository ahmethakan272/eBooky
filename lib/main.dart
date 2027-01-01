
import 'package:ebooky/common/login.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'firebase_options.dart';

// Ortak sayfalar
import 'package:ebooky/common/user_welcome_page.dart';

// Reader
import 'package:ebooky/reader/reader_home_page.dart';

// Publisher
import 'package:ebooky/publisher/author_home_page.dart';

// Editor
import 'package:ebooky/editor/editor_home_page.dart';

// Admin
import 'package:ebooky/admin/admin_home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final auth = FirebaseAuth.instance;

  debugPrint('Firebase bağlantısı başarılı!');
  debugPrint('Authentication hazır: ${auth.app.name}');

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'eBooky',

      home: const UserWelcomePage(),

      routes: {
        '/reader': (context) => const ReaderHomePage(),
        '/publisher': (context) => const AuthorHomePage(),
        '/editor': (context) => const EditorHomePage(),
        '/admin': (context) => const AdminHomePage(),
        '/login':(context) => const LoginPage(),
      },
    );
  }
}
