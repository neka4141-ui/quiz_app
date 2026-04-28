import 'dart:async';
import 'package:firebase_database/firebase_database.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quiz_app/models/room.dart';
import 'package:quiz_app/models/player.dart';

class RoomService {
  final FirebaseDatabase _rtdb = FirebaseDatabase.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  DatabaseReference get _roomsRef {
    return _rtdb.ref('rooms');
  }

  DatabaseReference get _answersRef {
    return _rtdb.ref('answers');
  }

  // Create a new room in RTDB
  Future<String> createRoom(String hostId, String hostName) async {
    try {
      final room = Room(hostId: hostId, hostName: hostName);
      await _roomsRef.child(room.code).set({
        'id': room.id,
        'code': room.code,
        'hostId': room.hostId,
        'hostName': room.hostName,
        'players': [room.hostId],
        'currentQuestionIndex': 0,
        'status': 'waiting',
        'selectedQuizId': null,
        'serverTimestamp': ServerValue.timestamp,
        'questionStartTime': null,
        'questionTimeLimit': null,
      });
      return room.code;
    } catch (e) {
      throw Exception('Failed to create room: $e');
    }
  }

  // Join a room
  Future<void> joinRoom(String code, Player player) async {
    try {
      final roomRef = _roomsRef.child(code);
      final snapshot = await roomRef.get();
      if (!snapshot.exists) {
        throw Exception('Room not found');
      }

      final roomData = snapshot.value as Map<dynamic, dynamic>?;
      final players = List<String>.from(roomData?['players'] ?? []);

      if (!players.contains(player.id)) {
        players.add(player.id);
        await roomRef.update({
          'players': players,
        });
      }

      // Store player details in Firestore
      await _firestore.collection('rooms').doc(code).collection('players').doc(player.id).set({
        'id': player.id,
        'name': player.name,
        'isHost': player.isHost,
        'score': player.score,
        'isOnline': true,
        'joinedAt': Timestamp.fromDate(player.joinedAt),
      }, SetOptions(merge: true));
    } catch (e) {
      throw Exception('Failed to join room: $e');
    }
  }

  // Leave a room
  Future<void> leaveRoom(String code, String playerId) async {
    try {
      final roomRef = _roomsRef.child(code);
      final snapshot = await roomRef.get();
      if (snapshot.exists) {
        final roomData = snapshot.value as Map<dynamic, dynamic>?;
        final players = List<String>.from(roomData?['players'] ?? []);
        players.remove(playerId);
        await roomRef.update({
          'players': players,
        });
      }

      await _firestore.collection('rooms').doc(code).collection('players').doc(playerId).update({
        'isOnline': false,
      });
    } catch (e) {
      throw Exception('Failed to leave room: $e');
    }
  }

  // Start the game
  Future<void> startGame(String code, String quizId, int firstQuestionIndex) async {
    try {
      await _roomsRef.child(code).update({
        'status': 'playing',
        'selectedQuizId': quizId,
        'currentQuestionIndex': firstQuestionIndex,
        'serverTimestamp': ServerValue.timestamp,
        'questionStartTime': ServerValue.timestamp,
        'questionTimeLimit': 30,
      });
    } catch (e) {
      throw Exception('Failed to start game: $e');
    }
  }

  // Move to next question
  Future<void> nextQuestion(String code, int nextIndex, int timeLimit) async {
    try {
      await _roomsRef.child(code).update({
        'currentQuestionIndex': nextIndex,
        'serverTimestamp': ServerValue.timestamp,
        'questionStartTime': ServerValue.timestamp,
        'questionTimeLimit': timeLimit,
      });
    } catch (e) {
      throw Exception('Failed to move to next question: $e');
    }
  }

  // Submit answer
  Future<void> submitAnswer(String code, String playerId, String questionId, String answer, bool isCorrect) async {
    try {
      await _answersRef.child(code).child(questionId).child(playerId).set({
        'playerId': playerId,
        'questionId': questionId,
        'answer': answer,
        'isCorrect': isCorrect,
        'timestamp': ServerValue.timestamp,
      });

      if (isCorrect) {
        final playerRef = _firestore.collection('rooms').doc(code).collection('players').doc(playerId);
        await _firestore.runTransaction((transaction) async {
          final snapshot = await transaction.get(playerRef);
          if (snapshot.exists) {
            final currentScore = (snapshot.data() as Map<String, dynamic>?)?['score'] ?? 0;
            transaction.update(playerRef, {'score': currentScore + 10});
          }
        });
      }
    } catch (e) {
      throw Exception('Failed to submit answer: $e');
    }
  }

  // End game
  Future<void> endGame(String code) async {
    try {
      await _roomsRef.child(code).update({
        'status': 'finished',
        'finishedAt': ServerValue.timestamp,
      });
    } catch (e) {
      throw Exception('Failed to end game: $e');
    }
  }

  // Listen to room changes
  Stream<DatabaseEvent> getRoomStream(String code) {
    return _roomsRef.child(code).onValue;
  }

  // Listen to answers
  Stream<DatabaseEvent> getAnswersStream(String code, String questionId) {
    return _answersRef.child(code).child(questionId).onValue;
  }

  // Get current room state
  Future<Map<dynamic, dynamic>?> getRoomState(String code) async {
    try {
      final snapshot = await _roomsRef.child(code).get();
      if (snapshot.exists) {
        return snapshot.value as Map<dynamic, dynamic>?;
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get room state: $e');
    }
  }

  // Calculate remaining time for synchronized timer
  int calculateRemainingTime(dynamic serverStartTime, int timeLimitSeconds) {
    if (serverStartTime == null) return timeLimitSeconds;

    int startTimeMs;
    if (serverStartTime is int) {
      startTimeMs = serverStartTime;
    } else if (serverStartTime is Map) {
      // Handle Firebase ServerValue.timestamp placeholder
      startTimeMs = DateTime.now().millisecondsSinceEpoch;
    } else {
      startTimeMs = DateTime.now().millisecondsSinceEpoch;
    }

    final elapsed = DateTime.now().millisecondsSinceEpoch - startTimeMs;
    final remaining = (timeLimitSeconds * 1000) - elapsed;
    return (remaining / 1000).ceil().clamp(0, timeLimitSeconds);
  }

  // Get player score
  Future<int> getPlayerScore(String code, String playerId) async {
    try {
      final doc = await _firestore.collection('rooms').doc(code).collection('players').doc(playerId).get();
      if (doc.exists) {
        return (doc.data()?['score'] as num?)?.toInt() ?? 0;
      }
      return 0;
    } catch (e) {
      return 0;
    }
  }

  // Update player score
  Future<void> updatePlayerScore(String code, String playerId, int score) async {
    try {
      await _firestore.collection('rooms').doc(code).collection('players').doc(playerId).update({
        'score': score,
      });
    } catch (e) {
      throw Exception('Failed to update player score: $e');
    }
  }
}
