import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/logout_action.dart';
import 'chat_detail_screen.dart';

/// 전체 채팅 화면 (PC 웹의 "전체 채팅" 화면 기준)
class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  Future<void> _openChat(ChatThread thread) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ChatDetailScreen(thread: thread)),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final threads = MockData.chatThreads;

    return Scaffold(
      appBar: AppBar(
        title: const Text('전체 채팅'),
        actions: const [LogoutAction()],
      ),
      body: threads.isEmpty
          ? const Center(
              child: Text(
                '대화 중인 채팅방이 없습니다',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          : ListView.separated(
              itemCount: threads.length,
              separatorBuilder: (_, __) =>
                  const Divider(height: 1, color: AppColors.cardBorder),
              itemBuilder: (context, index) {
                final t = threads[index];
                final last = t.lastMessage;
                return ListTile(
                  onTap: () => _openChat(t),
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primaryBlue.withOpacity(0.2),
                    child: Text(
                      t.name.substring(0, 1),
                      style: const TextStyle(
                        color: AppColors.primaryBlueLight,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  title: Text(
                    t.name,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  subtitle: Text(
                    last == null ? t.subtitle : last.text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12.5,
                    ),
                  ),
                  trailing: last == null
                      ? null
                      : Text(
                          _formatTime(last.sentAt),
                          style: const TextStyle(
                            color: AppColors.textHint,
                            fontSize: 11,
                          ),
                        ),
                );
              },
            ),
    );
  }
}

String _formatTime(DateTime d) {
  final hour = d.hour.toString().padLeft(2, '0');
  final minute = d.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}
