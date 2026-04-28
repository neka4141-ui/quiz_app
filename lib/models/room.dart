import 'package:uuid/uuid.dart';

class Room {
  final String id;
  final String code;
  final String hostId;
  final String hostName;
  final List<Player> players;
  final int currentQuestionIndex;
  final String status; // 'waiting', 'playing', 'finished'
  final String? selectedQuizId;
  final DateTime createdAt;
  final DateTime? startedAt;
  final DateTime? finishedAt;

  Room({
    String? id,
    String? code,
    required this.hostId,
    required this.hostName,
    List<Player>? players,
    this.currentQuestionIndex = 0,
    this.status = 'waiting',
    this.selectedQuizId,
    DateTime? createdAt,
    this.startedAt,
    this.finishedAt,
  })  : id = id ?? const Uuid().v4(),
        code = code ?? _generateCode(),
        players = players ?? [],
        createdAt = createdAt ?? DateTime.now();

  static String _generateCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final random = DateTime.now().millisecondsSinceEpoch;
    var result = '';
    for (var i = 0; i < 6; i++) {
      result += chars[(random >> (i * 5)) & 0x1F];
    }
    return result;
  }

  bool get isHost => players.any((p) => p.id == hostId && p.isHost);
  bool get isPlaying => status == 'playing';
  bool get isWaiting => status == 'waiting';
  bool get isFinished => status == 'finished';

  Room copyWith({
    String? id,
    String? code,
    String? hostId,
    String? hostName,
    List<Player>? players,
    int? currentQuestionIndex,
    String? status,
    String? selectedQuizId,
    DateTime? createdAt,
    DateTime? startedAt,
    DateTime? finishedAt,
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
      'players': players.map((p) => p.toMap()).toList(),
      'currentQuestionIndex': currentQuestionIndex,
      'status': status,
      'selectedQuizId': selectedQuizId,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'startedAt': startedAt?.millisecondsSinceEpoch,
      'finishedAt': finishedAt?.millisecondsSinceEpoch,
    };
  }

  factory Room.fromMap(Map<String, dynamic> map) {
    return Room(
      id: map['id'],
      code: map['code'],
      hostId: map['hostId'],
      hostName: map['hostName'],
      players: (map['players'] as List<dynamic>? ?? [])
          .map((p) => Player.fromMap(p as Map<String, dynamic>))
          .toList(),
      currentQuestionIndex: map['currentQuestionIndex'] ?? 0,
      status: map['status'] ?? 'waiting',
      selectedQuizId: map['selectedQuizId'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
      startedAt: map['startedAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['startedAt'])
          : null,
      finishedAt: map['finishedAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['finishedAt'])
          : null,
    );
  }
}

class Player {
  final String id;
  final String name;
  final bool isHost;
  final int score;
  final bool isOnline;
  final DateTime joinedAt;

  Player({
    required this.id,
    required this.name,
    this.isHost = false,
    this.score = 0,
    this.isOnline = true,
    DateTime? joinedAt,
  }) : joinedAt = joinedAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'isHost': isHost,
      'score': score,
      'isOnline': isOnline,
      'joinedAt': joinedAt.millisecondsSinceEpoch,
    };
  }

  factory Player.fromMap(Map<String, dynamic> map) {
    return Player(
      id: map['id'],
      name: map['name'],
      isHost: map['isHost'] ?? false,
      score: map['score'] ?? 0,
      isOnline: map['isOnline'] ?? true,
      joinedAt: DateTime.fromMillisecondsSinceEpoch(map['joinedAt']),
    );
  }

  Player copyWith({
    String? id,
    String? name,
    bool? isHost,
    int? score,
    bool? isOnline,
    DateTime? joinedAt,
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
