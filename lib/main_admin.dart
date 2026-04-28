import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/theme/theme.dart';
import 'package:quiz_app/services/firestore_service.dart';
import 'package:quiz_app/screens/admin_dashboard.dart';
import 'package:quiz_app/screens/admin_login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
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
          '/admin': (context) => const AdminDashboard(),
          '/admin/login': (context) => const AdminLoginScreen(),
        },
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeScalePageTransitionsBuilder(),
            TargetPlatform.iOS: FadeScalePageTransitionsBuilder(),
            TargetPlatform.macOS: FadeScalePageTransitionsBuilder(),
            TargetPlatform.windows: FadeScalePageTransitionsBuilder(),
            TargetPlatform.linux: FadeScalePageTransitionsBuilder(),
            TargetPlatform.web: FadeScalePageTransitionsBuilder(),
          },
        ),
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
    return _isAuthenticated ? const AdminDashboard() : const AdminLoginScreen();
  }
}

class FadeScalePageTransitionsBuilder extends PageTransitionsBuilder {
  const FadeScalePageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(
      opacity: animation,
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.95, end: 1.0).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeOut),
        ),
        child: child,
      ),
    );
  }
}
