import '../../domain/entities/knowledge_card.dart';

class MockData {
  static final List<KnowledgeCard> cards = [
    KnowledgeCard(
      id: '1',
      title: 'The Great Emu War',
      imageUrl: 'https://images.unsplash.com/photo-1517330357046-3ab5a5dd42a1?q=80&w=1000&auto=format&fit=crop',
      bulletPoints: [
        'In 1932, Australia declared war on emus.',
        'The military used machine guns against the birds.',
        'The emus won using guerrilla tactics.',
        'It highlighted the resilience of nature.',
      ],
      whyItMatters: 'It serves as a humorous yet poignant reminder of the unpredictability of human-wildlife conflict and the limitations of military force against nature.',
      category: CardCategory.history,
      createdAt: DateTime.now(),
    ),
    KnowledgeCard(
      id: '2',
      title: 'Compound Interest',
      imageUrl: 'https://images.unsplash.com/photo-1579621970563-ebec7560ff3e?q=80&w=1000&auto=format&fit=crop',
      bulletPoints: [
        'Albert Einstein called it the 8th wonder of the world.',
        'Small savings grow exponentially over time.',
        'A slight difference in rate changes everything.',
        'Time is your biggest asset, not just money.',
      ],
      whyItMatters: 'Understanding compound interest is fundamental to personal finance. Starting early can lead to massive wealth accumulation due to the snowball effect.',
      category: CardCategory.economics,
      createdAt: DateTime.now(),
    ),
    KnowledgeCard(
      id: '3',
      title: 'The Blue Whale Heart',
      imageUrl: 'https://images.unsplash.com/photo-1568430324023-e539667634f2?q=80&w=1000&auto=format&fit=crop',
      bulletPoints: [
        'A blue whale heart weighs about 400 pounds.',
        'It is roughly the size of a small car.',
        'You could swim through its arteries.',
        'It beats only 8 to 10 times a minute.',
      ],
      whyItMatters: 'It illustrates the sheer scale of marine life and biological engineering required to sustain the largest animal to have ever lived.',
      category: CardCategory.science,
      createdAt: DateTime.now(),
    ),
    KnowledgeCard(
      id: '4',
      title: 'The Library of Alexandria',
      imageUrl: 'https://images.unsplash.com/photo-1549675584-91f19337af3d?q=80&w=1000&auto=format&fit=crop',
      bulletPoints: [
        'It was the largest library of the ancient world.',
        'It aimed to collect all the world\'s knowledge.',
        'Its destruction is a symbol of cultural loss.',
        'Scholars worked there on physics and math.',
      ],
      whyItMatters: 'The loss of the Library of Alexandria represents a setback in human knowledge. It reminds us of the fragility of information and the importance of preservation.',
      category: CardCategory.history,
      createdAt: DateTime.now(),
    ),
     KnowledgeCard(
      id: '5',
      title: 'Photosynthesis Efficiency',
      imageUrl: 'https://images.unsplash.com/photo-1518118238797-50067053895a?q=80&w=1000&auto=format&fit=crop',
      bulletPoints: [
        'Plants are incredibly efficient energy converters.',
        'Quantum coherence helps them harvest light.',
        'This process sustains almost all life on Earth.',
        'Artificial photosynthesis is a clean energy goal.',
      ],
      whyItMatters: 'Understanding how plants harness energy at a quantum level could revolutionize solar power technology and our approach to renewable energy.',
      category: CardCategory.science,
      createdAt: DateTime.now(),
    ),
  ];
}
