import 'package:flutter/material.dart';

import '../models/models.dart';
import '../theme/app_theme.dart';
import 'board_screen.dart';
import 'chat_list_screen.dart';
import 'home_dashboard_screen.dart';
import 'new_request_screen.dart';
import 'request_list_screen.dart';

/// 로그인 후 진입하는 앱의 메인 셸.
/// PC 웹 버전의 홈 / 새 요청 / 지자체 게시판 / 전체 요청 목록 / 전체 채팅을
/// 모바일에서는 하단 내비게이션 바 5개 탭으로 구성했습니다.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;
  RequestStatus? _requestFilter;
  int _requestListKeySeed = 0;

  void _goTo(int index) => setState(() => _index = index);

  // 홈 화면의 "요청 현황" 카드에서 호출됩니다. 전체 요청 목록 탭을 해당
  // 상태로 필터링된 상태로 열기 위해 RequestListScreen에 새 key를 부여해
  // 상태를 새로 초기화합니다. (status == null 이면 "전체")
  void _openRequests(RequestStatus? status) {
    setState(() {
      _requestFilter = status;
      _requestListKeySeed++;
      _index = 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      HomeDashboardScreen(onNavigate: _goTo, onOpenRequests: _openRequests),
      const NewRequestScreen(),
      const BoardScreen(),
      RequestListScreen(
        key: ValueKey(_requestListKeySeed),
        initialStatusFilter: _requestFilter,
      ),
      const ChatListScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: tabs),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.card,
          border: Border(top: BorderSide(color: AppColors.cardBorder)),
        ),
        child: SafeArea(
          child: Row(
            children: [
              Expanded(
                child: _NavItem(
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home,
                  label: '홈',
                  selected: _index == 0,
                  onTap: () => _goTo(0),
                ),
              ),
              Expanded(
                child: _NavItem(
                  icon: Icons.add_box_outlined,
                  activeIcon: Icons.add_box,
                  label: '새 요청',
                  selected: _index == 1,
                  onTap: () => _goTo(1),
                ),
              ),
              Expanded(
                child: _NavItem(
                  icon: Icons.article_outlined,
                  activeIcon: Icons.article,
                  label: '지자체 게시판',
                  selected: _index == 2,
                  onTap: () => _goTo(2),
                ),
              ),
              Expanded(
                child: _NavItem(
                  icon: Icons.list_alt_outlined,
                  activeIcon: Icons.list_alt,
                  label: '전체 요청 목록',
                  selected: _index == 3,
                  onTap: () => _goTo(3),
                ),
              ),
              Expanded(
                child: _NavItem(
                  icon: Icons.chat_bubble_outline,
                  activeIcon: Icons.chat_bubble,
                  label: '전체 채팅',
                  selected: _index == 4,
                  onTap: () => _goTo(4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color =
        selected ? AppColors.primaryBlueLight : AppColors.textHint;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(selected ? activeIcon : icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: color,
                fontSize: 10.5,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
