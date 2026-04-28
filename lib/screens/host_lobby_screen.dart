import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/services/firestore_service.dart';
import 'package:quiz_app/services/room_service.dart';
import 'package:quiz_app/models/quiz.dart';
import 'package:quiz_app/widgets/neon_card.dart';
import 'package:quiz_app/widgets/glow_button.dart';
import 'package:quiz_app/widgets/player_avatar.dart';
import 'package:quiz_app/widgets/slide_indicator.dart';

class HostLobbyScreen extends StatefulWidget {
  final String roomCode;

  const HostLobbyScreen({super.key, required this.roomCode});

  @override
  State<HostLobbyScreen> createState() => _HostLobbyScreenState();
}

class _HostLobbyScreenState extends State<HostLobbyScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  List<Quiz> _quizzes = [];
  bool _isLoading = true;
  String? _selectedQuizId;

  @override
  void initState() {
    super.initState();
    _loadQuizzes();
  }

  Future<void> _loadQuizzes() async {
    try {
      final quizzes = await _firestoreService.getQuizzes();
      setState(() {
        _quizzes = quizzes;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _startGame() async {
    if (_selectedQuizId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a quiz')),
      );
      return;
    }

    final roomService = Provider.of<RoomService>(context, listen: false);
    try {
      await roomService.startGame(widget.roomCode, _selectedQuizId!, 0);
      Navigator.pushReplacementNamed(context, '/question');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to start game: $e')),
      );
    }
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
                // Header
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Host Lobby',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // Room Code Card
                NeonCard(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Text(
                        'Room Code',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: const Color(0xFF6C63FF),
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.roomCode,
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              fontSize: 48,
                              letterSpacing: 8,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Players List
                Text(
                  'Players (${0})',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Expanded(
                  flex: 2,
                  child: NeonCard(
                    padding: const EdgeInsets.all(16),
                    child: ListView.builder(
                      itemCount: 1, // Placeholder
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: const PlayerAvatar(
                            name: 'Host Player',
                            isOnline: true,
                            showStatus: true,
                          ),
                          title: const Text('Host Player'),
                          subtitle: const Text('You'),
                          trailing: const Icon(Icons.star, color: Color(0xFFFFD93D)),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Quiz Selection
                Text(
                  'Select Quiz',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Expanded(
                  flex: 3,
                  child: NeonCard(
                    padding: const EdgeInsets.all(16),
                    child: _isLoading
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: Color(0xFF6C63FF),
                            ),
                          )
                        : _quizzes.isEmpty
                            ? const Center(
                                child: Text('No quizzes available'),
                              )
                            : ListView.builder(
                                itemCount: _quizzes.length,
                                itemBuilder: (context, index) {
                                  final quiz = _quizzes[index];
                                  final isSelected = _selectedQuizId == quiz.id;
                                  return Card(
                                    color: isSelected
                                        ? const Color(0xFF6C63FF).withOpacity(0.2)
                                        : Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      side: BorderSide(
                                        color: isSelected
                                            ? const Color(0xFF6C63FF)
                                            : Colors.transparent,
                                      ),
                                    ),
                                    child: RadioListTile<String>(
                                      title: Text(quiz.title),
                                      subtitle: Text(quiz.description),
                                      value: quiz.id,
                                      groupValue: _selectedQuizId,
                                      onChanged: (value) {
                                        setState(() {
                                          _selectedQuizId = value;
                                        });
                                      },
                                      activeColor: const Color(0xFF6C63FF),
                                    ),
                                  );
                                },
                              ),
                  ),
                ),
                const SizedBox(height: 16),
                // Start Button
                GlowButton(
                  text: 'Start Game',
                  height: 56,
                  onPressed: _startGame,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
