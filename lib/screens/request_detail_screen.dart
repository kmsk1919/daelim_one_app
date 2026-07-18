import 'package:flutter/material.dart';

import '../data/app_session.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/status_badge.dart';

/// 요청 상세 화면 (PC 웹의 "요청 상세" 전체 화면 페이지 기준)
/// 기존에는 목록에서 탭하면 바텀시트로 떴지만, PC 화면과 동일하게
/// 별도의 전체 화면 페이지로 이동하도록 변경했습니다.
class RequestDetailScreen extends StatefulWidget {
  final ServiceRequest request;
  const RequestDetailScreen({super.key, required this.request});

  @override
  State<RequestDetailScreen> createState() => _RequestDetailScreenState();
}

class _RequestDetailScreenState extends State<RequestDetailScreen> {
  final _commentController = TextEditingController();

  ServiceRequest get request => widget.request;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  // 대기(0) / 접수(1) / 처리중(2) / 완료(3) 4단계 중 현재 단계 인덱스.
  // 목업 데이터에는 "접수" 상태가 별도로 없어서, 처리중부터는 접수까지
  // 완료된 것으로 간주합니다.
  int get _stage {
    switch (request.status) {
      case RequestStatus.waiting:
      case RequestStatus.hold:
        return 0;
      case RequestStatus.inProgress:
        return 2;
      case RequestStatus.done:
        return 3;
    }
  }

  String? get _primaryActionLabel {
    switch (request.status) {
      case RequestStatus.waiting:
      case RequestStatus.hold:
        return '접수 처리';
      case RequestStatus.inProgress:
        return '완료 처리';
      case RequestStatus.done:
        return null;
    }
  }

  // 보류 버튼은 처리가 끝나지 않은(대기/처리중) 요청에서만 노출합니다.
  bool get _canHold =>
      request.status == RequestStatus.waiting ||
      request.status == RequestStatus.inProgress;

  void _handlePrimaryAction() {
    final next = request.status == RequestStatus.inProgress
        ? RequestStatus.done
        : RequestStatus.inProgress;
    setState(() {
      request.status = next;
      request.history.add(
        RequestHistoryItem(
          status: next,
          at: DateTime.now(),
          actor: AppSession.userId,
          note: next == RequestStatus.done ? '처리 완료' : '접수 처리',
        ),
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${next.label} 상태로 변경되었습니다.')),
    );
  }

  void _handleHold() {
    setState(() {
      request.status = RequestStatus.hold;
      request.history.add(
        RequestHistoryItem(
          status: RequestStatus.hold,
          at: DateTime.now(),
          actor: AppSession.userId,
          note: '보류 처리',
        ),
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('보류 상태로 변경되었습니다.')),
    );
  }

  void _handleEdit() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('수정 기능은 준비 중입니다.')),
    );
  }

  void _submitComment() {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      request.comments.add(
        RequestComment(
          author: AppSession.userName,
          text: text,
          at: DateTime.now(),
        ),
      );
      _commentController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final actionLabel = _primaryActionLabel;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          request.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          if (actionLabel != null)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: TextButton.icon(
                onPressed: _handlePrimaryAction,
                icon: const Icon(Icons.check_circle_outline, size: 16),
                label: Text(actionLabel),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primaryBlueLight,
                ),
              ),
            ),
          if (_canHold)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: TextButton.icon(
                onPressed: _handleHold,
                icon: const Icon(Icons.pause_circle_outline, size: 16),
                label: const Text('보류'),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.statusHold,
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton.icon(
              onPressed: _handleEdit,
              icon: const Icon(Icons.edit_outlined, size: 16),
              label: const Text('수정'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                StatusBadge(status: request.status),
                const SizedBox(width: 8),
                _PillTag(text: request.priority),
                const SizedBox(width: 8),
                Text(
                  request.displayCode,
                  style: const TextStyle(
                    color: AppColors.textHint,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            if (request.status == RequestStatus.hold) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.statusHold.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                  border:
                      Border.all(color: AppColors.statusHold.withOpacity(0.4)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.pause_circle_outline,
                        size: 16, color: AppColors.statusHold),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '처리가 보류된 요청입니다. 아래 4단계 표시는 보류 전 진행 단계 기준입니다.',
                        style: TextStyle(
                          color: AppColors.statusHold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),
            _StageStepper(currentStage: _stage),
            const SizedBox(height: 20),
            _SectionCard(
              title: '설명',
              child: Text(
                request.content,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 13.5,
                  height: 1.6,
                ),
              ),
            ),
            const SizedBox(height: 14),
            _SectionCard(
              title: '첨부파일 (${request.attachments.length})',
              trailing: request.attachments.isEmpty
                  ? null
                  : const _RefreshHint(),
              child: request.attachments.isEmpty
                  ? const Text(
                      '첨부된 파일이 없습니다.',
                      style: TextStyle(
                        color: AppColors.textHint,
                        fontSize: 12.5,
                      ),
                    )
                  : Column(
                      children: request.attachments
                          .map((a) => _AttachmentRow(attachment: a))
                          .toList(),
                    ),
            ),
            const SizedBox(height: 14),
            _SectionCard(
              title: '댓글',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _commentController,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 13,
                          ),
                          decoration: const InputDecoration(
                            hintText: '댓글을 입력하세요... (JSM에도 동기화됩니다)',
                          ),
                          onSubmitted: (_) => _submitComment(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton.icon(
                        onPressed: _submitComment,
                        icon: const Icon(Icons.send, size: 15),
                        label: const Text('등록'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (request.comments.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    ...request.comments.map((c) => _CommentRow(comment: c)),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 14),
            _SectionCard(
              title: '요청 정보',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _InfoRow(label: '담당자', value: request.manager),
                  if (request.managerType != null)
                    _InfoRow(label: '담당자 유형', value: request.managerType!),
                  if (request.phone != null)
                    _InfoRow(label: '전화번호', value: request.phone!),
                  _InfoRow(label: '요청유형', value: request.displayTypeLabel),
                  if (request.serviceCategory != null)
                    _InfoRow(label: '서비스구분', value: request.serviceCategory!),
                  if (request.errorType != null)
                    _InfoRow(label: '오류유형', value: request.errorType!),
                  if (request.targetName != null)
                    _InfoRow(label: '주차장명', value: request.targetName!),
                  if (request.targetCode != null)
                    _InfoRow(label: '자치번호', value: request.targetCode!),
                  if (request.incidentAt != null)
                    _InfoRow(
                      label: '장애발생',
                      value: _formatDateTime(request.incidentAt!),
                    ),
                  _InfoRow(label: '지자체', value: request.district),
                  _InfoRow(label: '등록자', value: request.author),
                  _InfoRow(
                    label: '등록일',
                    value: _formatDateTime(request.createdAt),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _SectionCard(
              title: '처리 이력',
              child: request.history.isEmpty
                  ? const Text(
                      '처리 이력이 없습니다.',
                      style: TextStyle(
                        color: AppColors.textHint,
                        fontSize: 12.5,
                      ),
                    )
                  : Column(
                      children: request.history
                          .map((h) => _HistoryRow(item: h))
                          .toList(),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PillTag extends StatelessWidget {
  final String text;
  const _PillTag({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.inputFill,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _StageStepper extends StatelessWidget {
  final int currentStage; // 0~3
  const _StageStepper({required this.currentStage});

  static const _labels = ['대기', '접수', '처리중', '완료'];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(_labels.length * 2 - 1, (i) {
        if (i.isOdd) {
          final leftDone = (i - 1) ~/ 2 < currentStage;
          return Expanded(
            child: Container(
              height: 2,
              color: leftDone ? AppColors.primaryBlueLight : AppColors.cardBorder,
            ),
          );
        }
        final stepIndex = i ~/ 2;
        final done = stepIndex < currentStage;
        final active = stepIndex == currentStage;
        final highlighted = done || active;
        return Column(
          children: [
            Container(
              width: 30,
              height: 30,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: highlighted ? AppColors.primaryBlue : AppColors.inputFill,
                border: Border.all(
                  color: highlighted
                      ? AppColors.primaryBlue
                      : AppColors.inputBorder,
                ),
              ),
              child: Text(
                '${stepIndex + 1}',
                style: TextStyle(
                  color: highlighted ? Colors.white : AppColors.textHint,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _labels[stepIndex],
              style: TextStyle(
                color: highlighted
                    ? AppColors.primaryBlueLight
                    : AppColors.textHint,
                fontSize: 11,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? trailing;

  const _SectionCard({required this.title, required this.child, this.trailing});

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
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _RefreshHint extends StatelessWidget {
  const _RefreshHint();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.sync, size: 13, color: AppColors.primaryBlueLight),
        SizedBox(width: 4),
        Text(
          'JSM 동기화',
          style: TextStyle(
            color: AppColors.primaryBlueLight,
            fontSize: 11.5,
          ),
        ),
      ],
    );
  }
}

class _AttachmentRow extends StatelessWidget {
  final RequestAttachment attachment;
  const _AttachmentRow({required this.attachment});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.inputFill,
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(Icons.image_outlined,
                size: 18, color: AppColors.textSecondary),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  attachment.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.primaryBlueLight,
                    fontSize: 12.5,
                    decoration: TextDecoration.underline,
                  ),
                ),
                Text(
                  attachment.size,
                  style: const TextStyle(
                    color: AppColors.textHint,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.download_outlined,
              size: 17, color: AppColors.textSecondary),
          const SizedBox(width: 10),
          const Icon(Icons.delete_outline,
              size: 17, color: AppColors.textSecondary),
        ],
      ),
    );
  }
}

class _CommentRow extends StatelessWidget {
  final RequestComment comment;
  const _CommentRow({required this.comment});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                comment.author,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                _formatDateTime(comment.at),
                style: const TextStyle(
                  color: AppColors.textHint,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            comment.text,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 72,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.textHint,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  final RequestHistoryItem item;
  const _HistoryRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.only(top: 5, right: 10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: item.status.color,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    StatusBadge(status: item.status),
                    const SizedBox(width: 8),
                    Text(
                      '${_formatDateTime(item.at)} · ${item.actor}',
                      style: const TextStyle(
                        color: AppColors.textHint,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  item.note,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _formatDateTime(DateTime d) {
  final h = d.hour.toString().padLeft(2, '0');
  final m = d.minute.toString().padLeft(2, '0');
  return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')} $h:$m';
}
