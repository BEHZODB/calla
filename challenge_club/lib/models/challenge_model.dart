class ChallengeModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final int durationDays;
  final String creatorId;

  ChallengeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.durationDays,
    required this.creatorId,
  });

  factory ChallengeModel.fromMap(String id, Map<String, dynamic> m) {
    return ChallengeModel(
      id: id,
      title: m['title'] ?? '',
      description: m['description'] ?? '',
      category: m['category'] ?? 'General',
      durationDays: (m['durationDays'] ?? 7) as int,
      creatorId: m['creatorId'] ?? '',
    );
  }
}