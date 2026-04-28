import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/services/room_service.dart';
import 'package:quiz_app/widgets/glow_button.dart';
import 'package:quiz_app/screens/player_join_screen.dart';
import 'package:quiz_app/screens/host_lobby_screen.dart';
import 'package:quiz_app/theme/theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _bgController;
  late Animation<double> _bgAnimation;

  @override
  void initState() {
    super.initState();
    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);
    _bgAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _bgController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _bgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _bgAnimation,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF0F0F1A),
                  Color.lerp(
                    const Color(0xFF0F0F1A),
                    const Color(0xFF1A1A2E),
                    _bgAnimation.value,
                  )!,
                  Color.lerp(
                    const Color(0xFF1A1A2E),
                    const Color(0xFF0F0F1A),
                    _bgAnimation.value,
                  )!,
                ],
              ),
            ),
            child: child,
          );
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo/Title
                ScaleTransition(
                  scale: Tween<double>(begin: 0.8, end: 1.0).animate(
                    CurvedAnimation(
                      parent: _bgController,
                      curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: QuizTheme.vibrantGradient,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: QuizTheme.vibrantPurple.withOpacity(0.5),
                              blurRadius: 30,
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.quiz,
                          size: 64,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'QUIZ APP',
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              fontSize: 36,
                              letterSpacing: 4,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Challenge Your Knowledge',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: QuizTheme.vibrantCyan,
                              fontSize: 16,
                            ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                // Buttons
                FadeTransition(
                  opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
                    CurvedAnimation(
                      parent: _bgController,
                      curve: const Interval(0.5, 1.0, curve: Curves.easeOut),
                    ),
                  ),
                  child: Column(
                    children: [
                      GlowButton(
                        text: 'Create Room',
                        width: 280,
                        height: 56,
                        onPressed: () async {
                          final roomService = Provider.of<RoomService>(context, listen: false);
                          try {
                            final code = await roomService.createRoom('host_001', 'Host Player');
                            if (mounted) {
                              Navigator.push(
                                context,
                                FadeScalePageTransitionsBuilder().buildTransitions(
                                  MaterialPageRoute(
                                    builder: (context) => HostLobbyScreen(roomCode: code),
                                  ),
                                  context,
                                  const AnimationController(vsync: this, duration: Duration(milliseconds: 200)),
                                  const AnimationController(vsync: this, duration: Duration(milliseconds: 200)),
                                  null,
                                ),
                              );
                            }
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Failed to create room: $e')),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'OR',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: QuizTheme.textSecondary,
                            ),
                      ),
                      const SizedBox(height: 16),
                      GlowButton(
                        text: 'Join Room',
                        width: 280,
                        height: 56,
                        onPressed: () {
                          Navigator.push(
                            context,
                            FadeScalePageTransitionsBuilder().buildTransitions(
                              MaterialPageRoute(
                                builder: (context) => const PlayerJoinScreen(),
                              ),
                              context,
                              const AnimationController(vsync: this, duration: Duration(milliseconds: 200)),
                              const AnimationController(vsync: this, duration: Duration(milliseconds: 200)),
                              null,
                            ),
                          );
                        },
                        borderRadius: 16,
                      ),
                    ],
                  ),
                ),
                const Spacer(flex: 2),
              ],
            ),
          ),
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
