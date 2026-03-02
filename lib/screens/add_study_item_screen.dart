import 'package:flutter/material.dart';

import '../models/study_item.dart';
import '../services/study_service.dart';

class AddStudyItemScreen extends StatefulWidget {
  const AddStudyItemScreen({super.key, required this.studyService});

  final StudyService studyService;

  @override
  State<AddStudyItemScreen> createState() => _AddStudyItemScreenState();
}

class _AddStudyItemScreenState extends State<AddStudyItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _kanaController = TextEditingController();
  final _meaningController = TextEditingController();
  final _exampleController = TextEditingController();
  StudyType _selectedType = StudyType.vocab;

  Future<void> _saveItem() async {
    if (!_formKey.currentState!.validate()) return;

    final item = StudyItem(
      type: _selectedType,
      title: _titleController.text.trim(),
      kana: _kanaController.text.trim(),
      meaning: _meaningController.text.trim(),
      example: _exampleController.text.trim(),
    );

    await widget.studyService.addItem(item);
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _kanaController.dispose();
    _meaningController.dispose();
    _exampleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('学习内容を追加')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              DropdownButtonFormField<StudyType>(
                initialValue: _selectedType,
                decoration: const InputDecoration(
                  labelText: '学習タイプ',
                  border: OutlineInputBorder(),
                ),
                items: StudyType.values
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(_studyTypeLabel(type)),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value == null) return;
                  setState(() {
                    _selectedType = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: '日文内容',
                  hintText: '例: 食べる',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return '日文内容を入力してください';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _kanaController,
                decoration: const InputDecoration(
                  labelText: '読み方（かな）',
                  hintText: '例: たべる',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _meaningController,
                decoration: const InputDecoration(
                  labelText: '中文释义',
                  hintText: '例: 吃',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return '释义を入力してください';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _exampleController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: '例文（可选）',
                  hintText: '例: 毎朝パンを食べる。',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(onPressed: _saveItem, child: const Text('保存')),
            ],
          ),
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
