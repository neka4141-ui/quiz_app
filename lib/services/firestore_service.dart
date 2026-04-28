import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quiz_app/models/quiz.dart';
import 'package:quiz_app/models/question.dart';
import 'package:quiz_app/models/room.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get _quizzesCollection {
    return _firestore.collection('quizzes');
  }

  CollectionReference get _roomsCollection {
    return _firestore.collection('rooms');
  }

  // Quiz CRUD operations
  Future<String> createQuiz(Quiz quiz) async {
    try {
      final docRef = await _quizzesCollection.add(quiz.toMap());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to create quiz: $e');
    }
  }

  Future<void> updateQuiz(Quiz quiz) async {
    try {
      await _quizzesCollection.doc(quiz.id).update(quiz.toMap());
    } catch (e) {
      throw Exception('Failed to update quiz: $e');
    }
  }

  Future<void> deleteQuiz(String quizId) async {
    try {
      await _quizzesCollection.doc(quizId).delete();
    } catch (e) {
      throw Exception('Failed to delete quiz: $e');
    }
  }

  Future<Quiz?> getQuiz(String quizId) async {
    try {
      final doc = await _quizzesCollection.doc(quizId).get();
      if (doc.exists) {
        return Quiz.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get quiz: $e');
    }
  }

  Stream<List<Quiz>> getQuizzesStream() {
    return _quizzesCollection
        .where('isActive', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Quiz.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    });
  }

  Future<List<Quiz>> getQuizzes() async {
    try {
      final snapshot = await _quizzesCollection
          .where('isActive', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .get();
      return snapshot.docs
          .map((doc) => Quiz.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to get quizzes: $e');
    }
  }

  // Room operations
  Future<String> createRoom(Room room) async {
    try {
      final docRef = await _roomsCollection.doc(room.code).set(room.toMap());
      return room.code;
    } catch (e) {
      throw Exception('Failed to create room: $e');
    }
  }

  Future<Room?> getRoom(String code) async {
    try {
      final doc = await _roomsCollection.doc(code).get();
      if (doc.exists) {
        return Room.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get room: $e');
    }
  }

  Future<void> updateRoom(Room room) async {
    try {
      await _roomsCollection.doc(room.code).update(room.toMap());
    } catch (e) {
      throw Exception('Failed to update room: $e');
    }
  }

  Future<void> deleteRoom(String code) async {
    try {
      await _roomsCollection.doc(code).delete();
    } catch (e) {
      throw Exception('Failed to delete room: $e');
    }
  }

  Stream<Room?> getRoomStream(String code) {
    return _roomsCollection
        .doc(code)
        .snapshots()
        .map((snapshot) {
      if (snapshot.exists) {
        return Room.fromMap(snapshot.data() as Map<String, dynamic>);
      }
      return null;
    });
  }
}
