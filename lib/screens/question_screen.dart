import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/services/room_service.dart';
import 'package:quiz_app/services/firestore_service.dart';
import 'package:quiz_app/models/question.dart';
import 'package:quiz_app/widgets/neon_card.dart';
import 'package:quiz_app/widgets/countdown_timer.dart';
import 'package:quiz_app/widgets/slide_indicator.dart';
import 'package:quiz_app/theme/theme.dart';

class QuestionScreen extends StatefulWidget {
  final String roomCode;
  final String playerId;
  final String playerName;
  final bool isHost;

  const QuestionScreen({
    super.key,
    required this.roomCode,
    required this.playerId,
    required this.playerName,
    this.isHost = false,
  });

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  final RoomService _roomService = RoomService();
  final FirestoreService _firestoreService = FirestoreService();

  Question? _currentQuestion;
  int _remainingSeconds = 30;
  bool _isAnswered = false;
  bool _showCorrectAnswer = false;
  String? _selectedAnswer;
  bool _isCorrect = false;
  Timer? _timer;
  int _totalQuestions = 0;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadQuestion();
    _listenToRoom();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _listenToRoom() {
    _roomService.getRoomStream(widget.roomCode).listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data != null) {
        final newIndex = data['currentQuestionIndex'] ?? 0;
        if (newIndex != _currentIndex) {
          setState(() {
            _currentIndex = newIndex;
            _isAnswered = false;
            _showCorrectAnswer = false;
            _selectedAnswer = null;
          });
          _loadQuestion();
        }
      }
    });
  }

  Future<void> _loadQuestion() async {
    final selectedQuizId = await _getSelectedQuizId();
    if (selectedQuizId == null) return;

    try {
      final quiz = await _firestoreService.getQuiz(selectedQuizId);
      if (quiz != null && _currentIndex < quiz.questions.length) {
        setState(() {
          _currentQuestion = quiz.questions[_currentIndex];
          _remainingSeconds = _currentQuestion!.timeLimitSeconds;
          _totalQuestions = quiz.questions.length;
        });
        _startTimer();
      }
    } catch (e) {
      print('Error loading question: $e');
    }
  }

  Future<String?> _getSelectedQuizId() async {
    final room = await _roomService.getRoom(widget.roomCode);
    return room?.selectedQuizId;
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_remainingSeconds > 0 && !_isAnswered) {
            _remainingSeconds--;
          } else {
            timer.cancel();
            if (!_isAnswered) {
              _timeUp();
            }
          }
        });
      }
    });
  }

  void _timeUp() {
    setState(() {
      _isAnswered = true;
      _showCorrectAnswer = true;
      _isCorrect = false;
    });
    _submitAnswer(null);
    Future.delayed(const Duration(seconds: 2), _goToNext);
  }

  Future<void> _submitAnswer(String? answer) async {
    final isCorrect = answer == _currentQuestion?.correctAnswer;
    setState(() {
      _isAnswered = true;
      _selectedAnswer = answer;
      _isCorrect = isCorrect;
      _showCorrectAnswer = true;
    });

    try {
      await _roomService.submitAnswer(
        widget.roomCode,
        widget.playerId,
        _currentQuestion?.id ?? '',
        answer ?? '',
        isCorrect,
      );
    } catch (e) {
      print('Error submitting answer: $e');
    }

    if (!isCorrect) {
      _showShakeAnimation();
    }

    if (widget.isHost) {
      Future.delayed(const Duration(seconds: 2), _goToNext);
    }
  }

  void _showShakeAnimation() {
    // Shake animation would be implemented here
  }

  void _goToNext() {
    if (widget.isHost) {
      final nextIndex = _currentIndex + 1;
      if (nextIndex < _totalQuestions) {
        _roomService.nextQuestion(widget.roomCode, nextIndex, 30);
      } else {
        _roomService.endGame(widget.roomCode);
        Navigator.pushReplacementNamed(context, '/scoreboard', arguments: {
          'roomCode': widget.roomCode,
          'playerId': widget.playerId,
        });
      }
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
          child: _currentQuestion == null
              ? const Center(
                  child: CircularProgressIndicator(color: Color(0xFF6C63FF)),
                )
              : Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.close, color: Colors.white),
                            onPressed: () => Navigator.pop(context),
                          ),
                          Text(
                            'Question ${_currentIndex + 1}/$_totalQuestions',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          SizedBox(
                            width: 48,
                            height: 48,
                            child: CountdownTimerWidget(
                              totalSeconds: _currentQuestion!.timeLimitSeconds,
                              remainingSeconds: _remainingSeconds,
                              isRunning: !_isAnswered,
                              color: _remainingSeconds <= 5
                                  ? const Color(0xFFFF5252)
                                  : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      // Slide Indicator
                      SlideIndicator(
                        currentIndex: _currentIndex,
                        totalCount: _totalQuestions,
                      ),
                      const SizedBox(height: 32),
                      // Question Card
                      Expanded(
                        child: NeonCard(
                          padding: const EdgeInsets.all(24),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Text(
                                  _currentQuestion!.text,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 32),
                                ..._currentQuestion!.options.map((option) {
                                  final isSelected = _selectedAnswer == option;
                                  final isCorrect =
                                      option == _currentQuestion!.correctAnswer;
                                  final isWrongSelected =
                                      _isAnswered && isSelected && !isCorrect;

                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 300),
                                      decoration: BoxDecoration(
                                        color: _showCorrectAnswer
                                            ? isCorrect
                                                ? const Color(0xFF00E676)
                                                    .withOpacity(0.2)
                                                : isWrongSelected
                                                    ? const Color(0xFFFF5252)
                                                        .withOpacity(0.2)
                                                    : Colors.transparent
                                            : isSelected
                                                ? const Color(0xFF6C63FF)
                                                    .withOpacity(0.2)
                                                : Colors.transparent,
                                        border: Border.all(
                                          color: _showCorrectAnswer
                                              ? isCorrect
                                                  ? const Color(0xFF00E676)
                                                  : isWrongSelected
                                                      ? const Color(0xFFFF5252)
                                                      : QuizTheme.cardBorder
                                              : isSelected
                                                  ? const Color(0xFF6C63FF)
                                                  : QuizTheme.cardBorder,
                                          width: 2,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          borderRadius: BorderRadius.circular(12),
                                          onTap: _isAnswered
                                              ? null
                                              : () => _submitAnswer(option),
                                          child: Padding(
                                            padding: const EdgeInsets.all(16),
                                            child: Row(
                                              children: [
                                                Container(
                                                  width: 24,
                                                  height: 24,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                      color: isSelected
                                                          ? const Color(0xFF6C63FF)
                                                          : QuizTheme.cardBorder,
                                                      width: 2,
                                                    ),
                                                    color: isSelected
                                                        ? const Color(0xFF6C63FF)
                                                        : Colors.transparent,
                                                  ),
                                                  child: isSelected
                                                      ? const Icon(
                                                          Icons.check,
                                                          size: 16,
                                                          color: Colors.white,
                                                        )
                                                      : null,
                                                ),
                                                const SizedBox(width: 16),
                                                Expanded(
                                                  child: Text(
                                                    option,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyLarge
                                                        ?.copyWith(
                                                          color: _showCorrectAnswer
                                                              ? isCorrect
                                                                  ? const Color(0xFF00E676)
                                                                  : isWrongSelected
                                                                      ? const Color(0xFFFF5252)
                                                                      : Theme.of(context).textTheme.bodyLarge?.color
                                                              : Theme.of(context).textTheme.bodyLarge?.color,
                                                          fontWeight: isSelected
                                                              ? FontWeight.w600
                                                              : FontWeight.normal,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (!_isAnswered && widget.isHost)
                        Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: GlowButton(
                            text: 'Next Question',
                            height: 56,
                            onPressed: _goToNext,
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
