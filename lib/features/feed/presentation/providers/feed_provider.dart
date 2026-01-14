import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../data/datasources/mock_data.dart';
import '../../../../domain/entities/knowledge_card.dart';

final feedProvider = Provider<List<KnowledgeCard>>((ref) {
  // In a real app, this would be a FutureProvider fetching from a repository
  return MockData.cards;
});
