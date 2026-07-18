import 'package:flutter/material.dart';

import '../data/app_session.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/logout_action.dart';
import '../widgets/status_badge.dart';
import 'request_detail_screen.dart';

/// 홈(대시보드) 화면 (PC 웹의 로그인 후 첫 화면 기준)
/// 요청 현황 요약 카드, 최근 요청, 최근 공지사항, 빠른 메뉴로 구성됩니다.
class HomeDashboardScreen extends StatefulWidget {
  final ValueChanged<int>? onNavigate;
  final void Function(RequestStatus? status)? onOpenRequests;
  const HomeDashboardScreen({
    super.key,
    this.onNavigate,
    this.onOpenRequests,
  });

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  Future<void> _openRequest(ServiceRequest request) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => RequestDetailScreen(request: request)),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final requests = MockData.requests;
    final total = requests.length;
    final waiting =
        requests.where((r) => r.status == RequestStatus.waiting).length;
    final inProgress =
        requests.where((r) => r.status == RequestStatus.inProgress).length;
    final done = requests.where((r) => r.status == RequestStatus.done).length;
    final hold = requests.where((r) => r.status == RequestStatus.hold).length;
    final posts = MockData.boardPosts;

    return Scaffold(
      appBar: AppBar(
        title: const Text('홈'),
        actions: const [LogoutAction()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '안녕하세요, ${AppSession.userName}님 👋',
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '현재 처리 대기 중인 요청이 $waiting건 있습니다.',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () => widget.onNavigate?.call(1),
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('새 요청'),
                  style: ElevatedButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              '요청 현황',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _StatCard(
                    icon: Icons.assignment_outlined,
                    label: '전체',
                    value: total,
                    color: AppColors.primaryBlueLight,
                    onTap: () => widget.onOpenRequests?.call(null),
                  ),
                  _StatCard(
                    icon: Icons.schedule,
                    label: '대기',
                    value: waiting,
                    color: AppColors.statusWaiting,
                    onTap: () =>
                        widget.onOpenRequests?.call(RequestStatus.waiting),
                  ),
                  _StatCard(
                    icon: Icons.sync,
                    label: '진행중',
                    value: inProgress,
                    color: AppColors.statusInProgress,
                    onTap: () =>
                        widget.onOpenRequests?.call(RequestStatus.inProgress),
                  ),
                  _StatCard(
                    icon: Icons.check_circle_outline,
                    label: '완료',
                    value: done,
                    color: AppColors.statusDone,
                    onTap: () =>
                        widget.onOpenRequests?.call(RequestStatus.done),
                  ),
                  _StatCard(
                    icon: Icons.pause_circle_outline,
                    label: '보류',
                    value: hold,
                    color: AppColors.statusHold,
                    onTap: () =>
                        widget.onOpenRequests?.call(RequestStatus.hold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _DashboardCard(
              title: '최근 요청',
              onMore: () => widget.onNavigate?.call(3),
              child: requests.isEmpty
                  ? const Text(
                      '등록된 요청이 없습니다.',
                      style: TextStyle(color: AppColors.textHint, fontSize: 12.5),
                    )
                  : Column(
                      children: requests.take(5).map((r) {
                        return InkWell(
                          onTap: () => _openRequest(r),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        r.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: AppColors.textPrimary,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    StatusBadge(status: r.status),
                                  ],
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  '${r.district}  ${r.author} · ${_formatDate(r.createdAt)}',
                                  style: const TextStyle(
                                    color: AppColors.textHint,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
            ),
            const SizedBox(height: 14),
            _DashboardCard(
              title: '최근 공지사항',
              onMore: () => widget.onNavigate?.call(2),
              child: posts.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          '등록된 공지사항이 없습니다.',
                          style: TextStyle(
                              color: AppColors.textHint, fontSize: 12.5),
                        ),
                      ),
                    )
                  : Column(
                      children: posts.take(3).map((p) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Text(
                            p.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 12.5,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
            ),
            const SizedBox(height: 14),
            _DashboardCard(
              title: '빠른 메뉴',
              child: GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.6,
                children: [
                  _QuickMenuButton(
                    icon: Icons.add_box_outlined,
                    label: '새 요청 등록',
                    onTap: () => widget.onNavigate?.call(1),
                  ),
                  _QuickMenuButton(
                    icon: Icons.chat_bubble_outline,
                    label: '채팅 바로가기',
                    onTap: () => widget.onNavigate?.call(4),
                  ),
                  _QuickMenuButton(
                    icon: Icons.campaign_outlined,
                    label: '공지사항',
                    onTap: () => widget.onNavigate?.call(2),
                  ),
                  _QuickMenuButton(
                    icon: Icons.fact_check_outlined,
                    label: '설문조사',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('설문조사 기능은 준비 중입니다.')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;
  final Color color;
  final VoidCallback? onTap;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        width: 96,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(height: 10),
            Text(
              '$value',
              style: TextStyle(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.w800,
                height: 1.1,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 11,
                height: 1.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final Widget child;
  final VoidCallback? onMore;

  const _DashboardCard({required this.title, required this.child, this.onMore});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (onMore != null)
                TextButton(
                  onPressed: onMore,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(0, 0),
                  ),
                  child: const Text(
                    '전체보기',
                    style: TextStyle(
                      color: AppColors.primaryBlueLight,
                      fontSize: 12,
                    ),
                  ),
                ),
            ],
          ),
          const Divider(color: AppColors.cardBorder, height: 18),
          child,
        ],
      ),
    );
  }
}

class _QuickMenuButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickMenuButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: AppColors.inputFill,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.inputBorder),
        ),
        child: Row(
          children: [
            Icon(icon, size: 17, color: AppColors.primaryBlueLight),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _formatDate(DateTime d) {
  return '${d.year}.${d.month.toString().padLeft(2, '0')}.${d.day.toString().padLeft(2, '0')}';
}
