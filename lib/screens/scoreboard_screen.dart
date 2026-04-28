import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/services/room_service.dart';
import 'package:quiz_app/widgets/neon_card.dart';
import 'package:quiz_app/widgets/player_avatar.dart';
import 'package:quiz_app/widgets/glow_button.dart';

class ScoreboardScreen extends StatefulWidget {
  final String roomCode;
  final String playerId;

  const ScoreboardScreen({
    super.key,
    required this.roomCode,
    required this.playerId,
  });

  @override
  State<ScoreboardScreen> createState() => _ScoreboardScreenState();
}

class _ScoreboardScreenState extends State<ScoreboardScreen> with SingleTickerProviderStateMixin {
  final RoomService _roomService = RoomService();
  List<Map<String, dynamic>> _players = [];
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _loadPlayers();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadPlayers() async {
    // Simulated player data - in real app, fetch from Firestore
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      _players = [
        {'name': 'Player 1', 'score': 50, 'rank': 1},
        {'name': 'Player 2', 'score': 30, 'rank': 2},
        {'name': 'Player 3', 'score': 20, 'rank': 3},
        {'name': 'Player 4', 'score': 10, 'rank': 4},
      ];
    });
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F0F1A),
              Color(0xFF1A1A2E),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(height: 16),
                Text(
                  'Final Scoreboard',
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'Room: ${widget.roomCode}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFFB0B0B0),
                      ),
                ),
                const SizedBox(height: 32),
                Expanded(
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: ListView.builder(
                      itemCount: _players.length,
                      itemBuilder: (context, index) {
                        final player = _players[index];
                        final rank = player['rank'];
                        Color rankColor;
                        IconData rankIcon;

                        switch (rank) {
                          case 1:
                            rankColor = const Color(0xFFFFD93D);
                            rankIcon = Icons.emoji_events;
                            break;
                          case 2:
                            rankColor = const Color(0xFFC0C0C0);
                            rankIcon = Icons.emoji_events;
                            break;
                          case 3:
                            rankColor = const Color(0xFFCD7F32);
                            rankIcon = Icons.emoji_events;
                            break;
                          default:
                            rankColor = QuizTheme.textSecondary;
                            rankIcon = Icons.looks_one;
                        }

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: NeonCard(
                            padding: const EdgeInsets.all(20),
                            child: Row(
                              children: [
                                Container(
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: rankColor.withOpacity(0.2),
                                    border: Border.all(color: rankColor, width: 2),
                                  ),
                                  child: Center(
                                    child: rank <= 3
                                        ? Icon(rankIcon, color: rankColor, size: 24)
                                        : Text(
                                            '$rank',
                                            style: TextStyle(
                                              color: rankColor,
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        player['name'],
                                        style: Theme.of(context).textTheme.titleLarge,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${player['score']} points',
                                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                              color: QuizTheme.vibrantCyan,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (rank == 1)
                                  const Icon(Icons.star, color: Color(0xFFFFD93D)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                GlowButton(
                  text: 'Play Again',
                  height: 56,
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
