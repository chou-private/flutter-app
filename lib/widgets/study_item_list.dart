import 'package:flutter/material.dart';

import '../models/study_item.dart';
import '../services/study_service.dart';
import '../widgets/study_item_card.dart';

class StudyItemList extends StatefulWidget {
  const StudyItemList({super.key, required this.studyService});

  final StudyService studyService;
  @override
  State<StudyItemList> createState() => StudyItemListState();
}

class StudyItemListState extends State<StudyItemList> {
  List<StudyItem> _items = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async {
    final items = await widget.studyService.getItems();
    setState(() {
      _items = items;
      _isLoading = false;
    });
  }

  Future<void> _deleteItem(StudyItem item) async {
    setState(() => _items.removeWhere((value) => value.id == item.id));
    await widget.studyService.deleteItem(item.id);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_items.isEmpty) {
      return const Center(child: Text('まだ学習項目がありません。右下の + から追加してください。'));
    }

    return ListView.builder(
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: StudyItemCard(item: item, onDelete: () => _deleteItem(item)),
        );
      },
    );
  }
}
