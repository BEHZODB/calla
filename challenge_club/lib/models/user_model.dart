class UserModel {
  final String uid;
  final String username;
  final int coins;
  final int xp;
  final int level;
  final List<String> joinedChallenges;

  UserModel({
    required this.uid,
    required this.username,
    required this.coins,
    required this.xp,
    required this.level,
    required this.joinedChallenges,
  });

  factory UserModel.fromMap(String id, Map<String, dynamic> m) {
    return UserModel(
      uid: id,
      username: m['username'] ?? '',
      coins: (m['coins'] ?? 0) as int,
      xp: (m['xp'] ?? 0) as int,
      level: (m['level'] ?? 1) as int,
      joinedChallenges: List<String>.from(m['joinedChallenges'] ?? []),
    );
  }
}