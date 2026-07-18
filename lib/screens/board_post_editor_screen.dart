import 'package:flutter/material.dart';

import '../data/app_session.dart';
import '../data/mock_data.dart';
import '../models/models.dart';

/// 지자체 게시판 글쓰기 화면
class BoardPostEditorScreen extends StatefulWidget {
  const BoardPostEditorScreen({super.key});

  @override
  State<BoardPostEditorScreen> createState() => _BoardPostEditorScreenState();
}

class _BoardPostEditorScreenState extends State<BoardPostEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final nextId = (MockData.boardPosts.isEmpty
            ? 0
            : MockData.boardPosts.map((p) => p.id).reduce((a, b) => a > b ? a : b)) +
        1;

    MockData.boardPosts.insert(
      0,
      BoardPost(
        id: nextId,
        author: AppSession.userName,
        title: _titleController.text.trim(),
        content: _contentController.text.trim(),
        createdAt: DateTime.now(),
      ),
    );

    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('글쓰기'),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text('등록'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(hintText: '제목을 입력하세요'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? '제목을 입력하세요' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _contentController,
              minLines: 8,
              maxLines: 16,
              decoration: const InputDecoration(hintText: '내용을 입력하세요'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? '내용을 입력하세요' : null,
            ),
          ],
        ),
      ),
    );
  }
}
