import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/theme/theme.dart';
import 'package:quiz_app/services/room_service.dart';
import 'package:quiz_app/services/firestore_service.dart';
import 'package:quiz_app/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => FirestoreService()),
        Provider(create: (_) => RoomService()),
      ],
      child: MaterialApp(
        title: 'Quiz App',
        theme: QuizTheme.darkTheme,
        home: const HomeScreen(),
        debugShowCheckedModeBanner: false,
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
