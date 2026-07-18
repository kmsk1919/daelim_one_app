import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'login_screen.dart';

/// 로그인 성공 후 이동하는 임시 화면.
/// 지지체 게시판 / 전체 요청 목록 / 새 요청 등록 / 전체 채팅 화면은
/// 다음 단계에서 이어서 구현합니다.
class HomePlaceholderScreen extends StatelessWidget {
  const HomePlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.card,
        title: const Text('Service Desk'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            '로그인 성공\n\n다음 화면(지지체 게시판, 전체 요청 목록, 새 요청 등록,\n전체 채팅)은 다음 단계에서 이어서 구현합니다.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
        ),
      ),
    );
  }
}
