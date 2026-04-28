import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

class Room {
  final String id;
  final String code;
  final String hostId;
  final String hostName;
  final Map<String, Player> players;
  final int currentQuestionIndex;
  final String status; // 'waiting', 'playing', 'finished'
  final String? selectedQuizId;
  final Timestamp createdAt;
  final Timestamp? startedAt;
  final Timestamp? finishedAt;

  Room({
    String? id,
    String? code,
    required this.hostId,
    required this.hostName,
    Map<String, Player>? players,
    this.currentQuestionIndex = 0,
    this.status = 'waiting',
    this.selectedQuizId,
    Timestamp? createdAt,
    this.startedAt,
    this.finishedAt,
  })  : id = id ?? const Uuid().v4(),
        code = code ?? _generateCode(),
        players = players ?? {},
        createdAt = createdAt ?? Timestamp.now();

  static String _generateCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final random = DateTime.now().millisecondsSinceEpoch;
    var result = '';
    for (var i = 0; i < 6; i++) {
      result += chars[(random >> (i * 5)) & 0x1F];
    }
    return result;
  }

  bool get isHost => players.values.any((p) => p.id == hostId && p.isHost);
  bool get isPlaying => status == 'playing';
  bool get isWaiting => status == 'waiting';
  bool get isFinished => status == 'finished';

  Room copyWith({
    String? id,
    String? code,
    String? hostId,
    String? hostName,
    Map<String, Player>? players,
    int? currentQuestionIndex,
    String? status,
    String? selectedQuizId,
    Timestamp? createdAt,
    Timestamp? startedAt,
    Timestamp? finishedAt,
  }) {
    return Room(
      id: id ?? this.id,
      code: code ?? this.code,
      hostId: hostId ?? this.hostId,
      hostName: hostName ?? this.hostName,
      players: players ?? this.players,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      status: status ?? this.status,
      selectedQuizId: selectedQuizId ?? this.selectedQuizId,
      createdAt: createdAt ?? this.createdAt,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt ?? this.finishedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'code': code,
      'hostId': hostId,
      'hostName': hostName,
      'players': players.map((key, player) => MapEntry(key, player.toMap())),
      'currentQuestionIndex': currentQuestionIndex,
      'status': status,
      'selectedQuizId': selectedQuizId,
      'createdAt': createdAt,
      'startedAt': startedAt,
      'finishedAt': finishedAt,
    };
  }

  factory Room.fromMap(Map<String, dynamic> map) {
    return Room(
      id: map['id'],
      code: map['code'],
      hostId: map['hostId'],
      hostName: map['hostName'],
      players: (map['players'] as Map<String, dynamic>? ?? {}).map(
        (key, player) => MapEntry(key, Player.fromMap(player as Map<String, dynamic>)),
      ),
      currentQuestionIndex: map['currentQuestionIndex'] ?? 0,
      status: map['status'] ?? 'waiting',
      selectedQuizId: map['selectedQuizId'],
      createdAt: map['createdAt'] ?? Timestamp.now(),
      startedAt: map['startedAt'],
      finishedAt: map['finishedAt'],
    );
  }
}

class Player {
  final String id;
  final String name;
  final bool isHost;
  final int score;
  final bool isOnline;
  final Timestamp joinedAt;

  Player({
    required this.id,
    required this.name,
    this.isHost = false,
    this.score = 0,
    this.isOnline = true,
    Timestamp? joinedAt,
  }) : joinedAt = joinedAt ?? Timestamp.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'isHost': isHost,
      'score': score,
      'isOnline': isOnline,
      'joinedAt': joinedAt,
    };
  }

  factory Player.fromMap(Map<String, dynamic> map) {
    return Player(
      id: map['id'],
      name: map['name'],
      isHost: map['isHost'] ?? false,
      score: map['score'] ?? 0,
      isOnline: map['isOnline'] ?? true,
      joinedAt: map['joinedAt'] ?? Timestamp.now(),
    );
  }

  Player copyWith({
    String? id,
    String? name,
    bool? isHost,
    int? score,
    bool? isOnline,
    Timestamp? joinedAt,
  }) {
    return Player(
      id: id ?? this.id,
      name: name ?? this.name,
      isHost: isHost ?? this.isHost,
      score: score ?? this.score,
      isOnline: isOnline ?? this.isOnline,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
