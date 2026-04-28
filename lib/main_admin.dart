import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/theme/theme.dart';
import 'package:quiz_app/services/firestore_service.dart';
import 'package:quiz_app/screens/admin_dashboard.dart';
import 'package:quiz_app/screens/admin_login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Инициализируем Firebase с опциями из твоего конфига
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDF05XyqmMt66KeVd5oMaGSkFHhRx7M41c",
      authDomain: "quiz-app-5a152.firebaseapp.com",
      projectId: "quiz-app-5a152",
      storageBucket: "quiz-app-5a152.firebasestorage.app",
      messagingSenderId: "274599158949",
      appId: "1:274599158949:web:c4d428aa7586dd9fbe594c",
      measurementId: "G-SG43P932W4",
    ),
  );

  runApp(const AdminApp());
}

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (_) => FirestoreService(),
      child: MaterialApp(
        title: 'Quiz Admin Panel',
        theme: QuizTheme.darkTheme,
        home: const AdminGate(),
        debugShowCheckedModeBanner: false,
        routes: {
          '/admin': (context) => AdminDashboardScreen(),
          '/admin/login': (context) => AdminLoginScreen(),
        },
      ),
    );
  }
}

class AdminGate extends StatefulWidget {
  const AdminGate({super.key});

  @override
  State<AdminGate> createState() => _AdminGateState();
}

class _AdminGateState extends State<AdminGate> {
  bool _isAuthenticated = false;
  bool _isChecking = true;

  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  void _checkAuth() async {
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      _isChecking = false;
      _isAuthenticated = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isChecking) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF6C63FF)),
        ),
      );
    }
    return _isAuthenticated ? AdminDashboardScreen() : AdminLoginScreen();
  }
}