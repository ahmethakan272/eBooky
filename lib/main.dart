
import 'package:flutter/material.dart';
import 'package:ebook_app/loginchoice.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await FirebaseFirestore.instance
      .collection('connection_test')
      .doc('test')
      .set({
    'status': 'connected',
    'date': DateTime.now().toIso8601String(),
  });

  print('Firestore bağlantısı başarılı!');

  final auth = FirebaseAuth.instance;
  print('Authentication bağlantısı hazır: ${auth.app.name}');

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LoginChoice(),
    );
  }
}
