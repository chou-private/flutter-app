import 'package:flutter/material.dart';

import '../models/study_item.dart';
import '../services/study_service.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key, required this.studyService});

  final StudyService studyService;

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  bool _isLoading = true;
  List<StudyItem> _reviews = [];
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadReviews();
  }

  Future<void> _loadReviews() async {
    final reviews = await widget.studyService.getTodayReviews();
    setState(() {
      _reviews = reviews;
      _currentIndex = 0;
      _isLoading = false;
    });
  }

  Future<void> _answer(bool remembered) async {
    if (_reviews.isEmpty || _currentIndex >= _reviews.length) return;

    final item = _reviews[_currentIndex];
    await widget.studyService.markReviewResult(
      itemId: item.id,
      remembered: remembered,
    );

    setState(() {
      _currentIndex += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final finished = _currentIndex >= _reviews.length;
    final current = !finished ? _reviews[_currentIndex] : null;

    return Scaffold(
      appBar: AppBar(title: const Text('今日の復習')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: finished
            ? _FinishedView(
                total: _reviews.length,
                onBack: () => Navigator.pop(context, true),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('進捗: ${_currentIndex + 1} / ${_reviews.length}'),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            current!.title,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          if (current.kana.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text('読み: ${current.kana}'),
                          ],
                          const SizedBox(height: 12),
                          Text('意味: ${current.meaning}'),
                          if (current.example.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            Text('例文: ${current.example}'),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _answer(false),
                          child: const Text('不认识'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _answer(true),
                          child: const Text('认识'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}

class _FinishedView extends StatelessWidget {
  const _FinishedView({required this.total, required this.onBack});

  final int total;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('今天复习完成，已处理 $total 张卡片。'),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onBack, child: const Text('返回首页')),
        ],
      ),
    );
  }
}
