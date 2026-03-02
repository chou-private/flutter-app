import 'package:flutter/material.dart';
import '../models/study_item.dart';

class StudyItemCard extends StatelessWidget {
  final StudyItem item;
  final VoidCallback? onDelete;

  const StudyItemCard({super.key, required this.item, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue.shade600,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    _studyTypeLabel(item.type),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete_outline, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              item.title,
              style: const TextStyle(fontSize: 24, color: Colors.white),
            ),
            if (item.kana.isNotEmpty)
              Text(item.kana, style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 6),
            Text(item.meaning, style: const TextStyle(color: Colors.white)),
            if (item.example.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(item.example, style: const TextStyle(color: Colors.white70)),
            ],
          ],
        ),
      ),
    );
  }
}

String _studyTypeLabel(StudyType type) {
  switch (type) {
    case StudyType.vocab:
      return '単語';
    case StudyType.grammar:
      return '文法';
    case StudyType.listening:
      return '聴解';
    case StudyType.shadowing:
      return 'シャドーイング';
  }
}
