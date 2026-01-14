import 'package:equatable/equatable.dart';

enum CardCategory {
  history,
  geography,
  science,
  economics,
  generalKnowledge,
  currentAffairs,
}

class KnowledgeCard extends Equatable {
  final String id;
  final String title;
  final String imageUrl;
  final List<String> bulletPoints;
  final String whyItMatters;
  final CardCategory category;
  final DateTime createdAt;

  const KnowledgeCard({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.bulletPoints,
    required this.whyItMatters,
    required this.category,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, title, imageUrl, bulletPoints, whyItMatters, category, createdAt];
}
