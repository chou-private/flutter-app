import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/review_screen.dart';
import 'package:flutter_application_1/screens/add_study_item_screen.dart';

import '../services/study_service.dart';
import '../widgets/study_item_list.dart';

class StudyHomeScreen extends StatefulWidget {
  const StudyHomeScreen({super.key, required this.studyService});

  final StudyService studyService;

  @override
  StudyHomeScreenState createState() => StudyHomeScreenState();
}

class StudyHomeScreenState extends State<StudyHomeScreen> {
  Key _studyListKey = UniqueKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('日本語学習')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  final updated = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ReviewScreen(studyService: widget.studyService),
                    ),
                  );
                  if (updated == true) {
                    setState(() {
                      _studyListKey = UniqueKey();
                    });
                  }
                },
                icon: const Icon(Icons.menu_book),
                label: const Text('今日の復習を始める'),
              ),
            ),
          ),
          Expanded(
            child: StudyItemList(
              key: _studyListKey,
              studyService: widget.studyService,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final updated = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  AddStudyItemScreen(studyService: widget.studyService),
            ),
          );
          if (updated == true) {
            setState(() {
              _studyListKey = UniqueKey();
            });
          }
        },
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
