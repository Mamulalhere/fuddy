import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../domain/entities/knowledge_card.dart';

class KnowledgeCardWidget extends StatefulWidget {
  final KnowledgeCard card;

  const KnowledgeCardWidget({super.key, required this.card});

  @override
  State<KnowledgeCardWidget> createState() => _KnowledgeCardWidgetState();
}

class _KnowledgeCardWidgetState extends State<KnowledgeCardWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Category Tag
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getCategoryColor(widget.card.category).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  widget.card.category.name.toUpperCase(),
                  style: GoogleFonts.outfit(
                    color: _getCategoryColor(widget.card.category),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              // Image (Flexible to prevent overflow)
              Expanded(
                flex: 3,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                    ),
                    child: Image.network(
                      widget.card.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Center(
                        child: Icon(Icons.image_not_supported, color: AppColors.secondary, size: 40),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Content Section
              Expanded(
                flex: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      widget.card.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontSize: 28, // Slightly smaller to ensure fit
                        height: 1.1,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Bullet Points
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start, // Top align bullets
                        children: [
                          ...widget.card.bulletPoints.take(3).map((point) => Padding( // Limit to 3 for safety
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: CircleAvatar(
                                    radius: 3,
                                    backgroundColor: Theme.of(context).primaryColor,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    point,
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis, // Prevent overflow
                                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // "Why It Matters" (Compact)
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    border: Border.all(
                      color: AppColors.primary.withOpacity(0.1),
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min, // Keep it compact
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Why it matters",
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Icon(
                            _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                            color: AppColors.primary,
                            size: 20,
                          ),
                        ],
                      ),
                      if (_isExpanded) ...[
                        const SizedBox(height: 8),
                         ConstrainedBox(
                           constraints: const BoxConstraints(maxHeight: 100), // Limit expansion
                           child: SingleChildScrollView( // Only this tiny part scrolls if needed
                             child: Text(
                              widget.card.whyItMatters,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontStyle: FontStyle.italic,
                                fontSize: 14,
                                color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.8),
                              ),
                             ),
                           ),
                         ),
                      ]
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16), // Bottom nav buffer
            ],
          ),
        ),
      ),
    );
  }

  Color _getCategoryColor(CardCategory category) {
    switch (category) {
      case CardCategory.history: return AppColors.history;
      case CardCategory.science: return AppColors.science;
      case CardCategory.geography: return AppColors.geography;
      case CardCategory.economics: return AppColors.economics;
      default: return AppColors.accent;
    }
  }
}
