import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:quiz_app/widgets/neon_card.dart';
import 'package:quiz_app/widgets/player_avatar.dart';
import 'package:quiz_app/widgets/glow_button.dart';

class FinalResultsScreen extends StatefulWidget {
  final String roomCode;
  final String playerId;

  const FinalResultsScreen({
    super.key,
    required this.roomCode,
    required this.playerId,
  });

  @override
  State<FinalResultsScreen> createState() => _FinalResultsScreenState();
}

class _FinalResultsScreenState extends State<FinalResultsScreen> {
  late ConfettiController _confettiController;
  final List<Map<String, dynamic>> _players = [
    {'name': 'Champion', 'score': 100, 'rank': 1},
    {'name': 'Runner Up', 'score': 70, 'rank': 2},
    {'name': 'Third Place', 'score': 50, 'rank': 3},
    {'name': 'Player Four', 'score': 30, 'rank': 4},
  ];

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 5));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _confettiController.play();
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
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
          ),
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            maxBlastForce: 20,
            minBlastForce: 10,
            emissionFrequency: 0.05,
            numberOfParticles: 20,
            gravity: 0.3,
            colors: const [
              Color(0xFF6C63FF),
              Color(0xFF00D2FF),
              Color(0xFF00E676),
              Color(0xFFFFD93D),
              Color(0xFFFF5252),
            ],
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Game Complete!',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          fontSize: 40,
                          color: const Color(0xFF6C63FF),
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Congratulations to all players!',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFFB0B0B0),
                        ),
                  ),
                  const SizedBox(height: 32),
                  // Podium
                  Expanded(
                    child: Center(
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          // Third Place
                          Positioned(
                            bottom: 0,
                            left: 20,
                            child: _buildPodiumPlayer(
                              _players[2],
                              height: 180,
                              color: const Color(0xFFCD7F32),
                            ),
                          ),
                          // First Place
                          Positioned(
                            bottom: 20,
                            child: _buildPodiumPlayer(
                              _players[0],
                              height: 220,
                              color: const Color(0xFFFFD93D),
                            ),
                          ),
                          // Second Place
                          Positioned(
                            bottom: 40,
                            right: 20,
                            child: _buildPodiumPlayer(
                              _players[1],
                              height: 200,
                              color: const Color(0xFFC0C0C0),
                            ),
                          ),
                          // Fourth Place
                          Positioned(
                            bottom: 0,
                            right: 20,
                            child: _buildPodiumPlayer(
                              _players[3],
                              height: 160,
                              color: Colors.transparent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  NeonCard(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Text(
                          'Room Code: ${widget.roomCode}',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        GlowButton(
                          text: 'Create New Game',
                          height: 50,
                          onPressed: () {
                            Navigator.popUntil(context, (route) => route.isFirst);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPodiumPlayer(
    Map<String, dynamic> player, {
    required double height,
    required Color color,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.3),
            border: Border.all(color: color, width: 3),
          ),
          child: Center(
            child: Text(
              '${player['rank']}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(
                player['name'],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${player['score']} pts',
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
