import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/services/room_service.dart';
import 'package:quiz_app/widgets/neon_card.dart';
import 'package:quiz_app/widgets/player_avatar.dart';
import 'package:lottie/lottie.dart';

class PlayerLobbyScreen extends StatefulWidget {
  final String roomCode;
  final String playerId;
  final String playerName;

  const PlayerLobbyScreen({
    super.key,
    required this.roomCode,
    required this.playerId,
    required this.playerName,
  });

  @override
  State<PlayerLobbyScreen> createState() => _PlayerLobbyScreenState();
}

class _PlayerLobbyScreenState extends State<PlayerLobbyScreen> {
  final RoomService _roomService = RoomService();
  String _status = 'waiting';
  int _currentQuestionIndex = 0;

  @override
  void initState() {
    super.initState();
    _listenToRoom();
  }

  void _listenToRoom() {
    _roomService.getRoomStream(widget.roomCode).listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data != null) {
        setState(() {
          _status = data['status'] ?? 'waiting';
          _currentQuestionIndex = data['currentQuestionIndex'] ?? 0;
        });

        if (_status == 'playing') {
          Navigator.pushReplacementNamed(context, '/question', arguments: {
            'roomCode': widget.roomCode,
            'playerId': widget.playerId,
            'playerName': widget.playerName,
          });
        }
      }
    });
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
                // Back button
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(height: 16),
                // Room Code
                NeonCard(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.lock, color: Color(0xFF6C63FF)),
                      const SizedBox(width: 12),
                      Text(
                        widget.roomCode,
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              fontSize: 36,
                              letterSpacing: 4,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Status
                Text(
                  _status == 'waiting' ? 'Waiting for Host' : 'Game Starting...',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 32),
                // Lottie Animation
                Expanded(
                  child: Center(
                    child: Lottie.asset(
                      'assets/animations/waiting.json',
                      width: 200,
                      height: 200,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.hourglass_empty,
                          size: 100,
                          color: Color(0xFF6C63FF),
                        );
                      },
                    ),
                  ),
                ),
                // Player Info
                NeonCard(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      PlayerAvatar(
                        name: widget.playerName,
                        isOnline: true,
                        size: 40,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.playerName,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            Text(
                              'Ready to play!',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: const Color(0xFF00E676),
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
