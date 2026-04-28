import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/theme/theme.dart';
import 'package:quiz_app/services/room_service.dart';
import 'package:quiz_app/services/firestore_service.dart';
import 'package:quiz_app/screens/home_screen.dart';
import 'package:quiz_app/screens/player_join_screen.dart';
import 'package:quiz_app/screens/player_lobby_screen.dart';
import 'package:quiz_app/screens/question_screen.dart';
import 'package:quiz_app/screens/answer_reveal_screen.dart';
import 'package:quiz_app/screens/scoreboard_screen.dart';
import 'package:quiz_app/screens/final_results_screen.dart';
import 'package:quiz_app/screens/host_lobby_screen.dart';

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
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/player_join':
              return _buildFadeRoute(
                context,
                const PlayerJoinScreen(),
              );
            case '/player_lobby':
              final args = settings.arguments as Map<String, String>?;
              return _buildFadeRoute(
                context,
                PlayerLobbyScreen(
                  roomCode: args?['roomCode'] ?? '',
                  playerId: args?['playerId'] ?? '',
                  playerName: args?['playerName'] ?? '',
                ),
              );
            case '/question':
              final args = settings.arguments as Map<String, String>?;
              return _buildFadeRoute(
                context,
                QuestionScreen(
                  roomCode: args?['roomCode'] ?? '',
                  playerId: args?['playerId'] ?? '',
                  playerName: args?['playerName'] ?? '',
                  isHost: false,
                ),
              );
            case '/host_question':
              final args = settings.arguments as Map<String, String>?;
              return _buildFadeRoute(
                context,
                QuestionScreen(
                  roomCode: args?['roomCode'] ?? '',
                  playerId: args?['playerId'] ?? '',
                  playerName: args?['playerName'] ?? '',
                  isHost: true,
                ),
              );
            case '/host_lobby':
              final args = settings.arguments as Map<String, dynamic>?;
              return _buildFadeRoute(
                context,
                HostLobbyScreen(roomCode: args?['roomCode'] ?? ''),
              );
            case '/answer_reveal':
              return _buildFadeRoute(
                context,
                const AnswerRevealScreen(
                  question: Question(
                    id: '',
                    text: '',
                    type: 'multiple_choice',
                    options: [],
                    correctAnswer: '',
                    timeLimitSeconds: 30,
                  ),
                  selectedAnswer: '',
                  isCorrect: false,
                  onNext: null,
                ),
              );
            case '/scoreboard':
              final args = settings.arguments as Map<String, String>?;
              return _buildFadeRoute(
                context,
                ScoreboardScreen(
                  roomCode: args?['roomCode'] ?? '',
                  playerId: args?['playerId'] ?? '',
                ),
              );
            case '/final_results':
              final args = settings.arguments as Map<String, String>?;
              return _buildFadeRoute(
                context,
                FinalResultsScreen(
                  roomCode: args?['roomCode'] ?? '',
                  playerId: args?['playerId'] ?? '',
                ),
              );
            default:
              return _buildFadeRoute(context, const HomeScreen());
          }
        },
      ),
    );
  }

  Route<dynamic> _buildFadeRoute(BuildContext context, Widget child) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.95, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOut),
            ),
            child: child,
          ),
        );
      },
    );
  }
}
