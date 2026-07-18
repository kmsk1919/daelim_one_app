import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// 민원(요청) 상태
enum RequestStatus { waiting, inProgress, done, hold }

extension RequestStatusX on RequestStatus {
  String get label {
    switch (this) {
      case RequestStatus.waiting:
        return '대기';
      case RequestStatus.inProgress:
        return '진행중';
      case RequestStatus.done:
        return '완료';
      case RequestStatus.hold:
        return '보류';
    }
  }

  Color get color {
    switch (this) {
      case RequestStatus.waiting:
        return AppColors.statusWaiting;
      case RequestStatus.inProgress:
        return AppColors.statusInProgress;
      case RequestStatus.done:
        return AppColors.statusDone;
      case RequestStatus.hold:
        return AppColors.statusHold;
    }
  }
}

/// 요청 유형 (새 요청 등록 화면의 4개 카드)
enum RequestType { system, tech, inquiry, etc }

extension RequestTypeX on RequestType {
  String get label {
    switch (this) {
      case RequestType.system:
        return '시스템';
      case RequestType.tech:
        return '기술';
      case RequestType.inquiry:
        return '문의';
      case RequestType.etc:
        return '기타';
    }
  }

  IconData get icon {
    switch (this) {
      case RequestType.system:
        return Icons.dns_outlined;
      case RequestType.tech:
        return Icons.build_outlined;
      case RequestType.inquiry:
        return Icons.help_outline;
      case RequestType.etc:
        return Icons.more_horiz;
    }
  }
}

/// 요청 상세 화면의 첨부파일 한 건
class RequestAttachment {
  final String name;
  final String size;

  RequestAttachment({required this.name, required this.size});
}

/// 요청 처리 이력 한 건 (상세 화면 우측 "처리 이력")
class RequestHistoryItem {
  final RequestStatus status;
  final DateTime at;
  final String actor;
  final String note;

  RequestHistoryItem({
    required this.status,
    required this.at,
    required this.actor,
    this.note = '요청 등록',
  });
}

/// 요청 상세 화면의 댓글 한 건
class RequestComment {
  final String author;
  final String text;
  final DateTime at;

  RequestComment({required this.author, required this.text, required this.at});
}

/// 민원(요청) 한 건
class ServiceRequest {
  final int id;
  final String district; // 지자체
  final String author; // 작성자
  final String title; // 제목
  final String content; // 내용
  RequestStatus status;
  final String manager; // 담당자
  final RequestType type;
  final DateTime createdAt;

  // 상세 화면(PC "요청 정보" 패널)에서 사용하는 부가 정보 - 없으면 '-'로 표시됩니다.
  final String? code; // 접수번호 (예: DHSD-6901)
  final String priority; // 우선순위 (예: 보통 / 긴급)
  final String? requestTypeLabel; // 상세 화면에 표시할 요청유형 문구 (없으면 type.label 사용)
  final String? serviceCategory; // 서비스구분
  final String? errorType; // 오류유형
  final String? targetName; // 대상명 (주차장명 등)
  final String? targetCode; // 자치번호 등 관리 코드
  final DateTime? incidentAt; // 장애발생 일시
  final String? managerType; // 담당자 유형 (새 요청 등록 화면에서 선택)
  final String? phone; // 담당자 전화번호 (새 요청 등록 화면에서 입력)
  final List<RequestAttachment> attachments;
  final List<RequestHistoryItem> history;
  final List<RequestComment> comments;

  ServiceRequest({
    required this.id,
    required this.district,
    required this.author,
    required this.title,
    required this.content,
    required this.status,
    required this.manager,
    required this.type,
    required this.createdAt,
    this.code,
    this.priority = '보통',
    this.requestTypeLabel,
    this.serviceCategory,
    this.errorType,
    this.targetName,
    this.targetCode,
    this.incidentAt,
    this.managerType,
    this.phone,
    List<RequestAttachment>? attachments,
    List<RequestHistoryItem>? history,
    List<RequestComment>? comments,
  })  : attachments = attachments ?? [],
        history = history ?? [],
        comments = comments ?? [];

  String get displayCode => code ?? 'DHSD-${id.toString().padLeft(4, '0')}';
  String get displayTypeLabel => requestTypeLabel ?? type.label;
}

/// 지자체 게시판 글
class BoardPost {
  final int id;
  final String author;
  final String title;
  final String content;
  final DateTime createdAt;

  BoardPost({
    required this.id,
    required this.author,
    required this.title,
    required this.content,
    required this.createdAt,
  });
}

/// 채팅 메시지
class ChatMessage {
  final String senderName;
  final String text;
  final DateTime sentAt;
  final bool isMe;

  ChatMessage({
    required this.senderName,
    required this.text,
    required this.sentAt,
    required this.isMe,
  });
}

/// 채팅방(상대방 1명 기준 - 전체 채팅 목록의 각 행)
class ChatThread {
  final int id;
  final String name; // 상대방 이름 / 부서명
  final String subtitle; // 부서, 직책 등 부가 정보
  final List<ChatMessage> messages;

  ChatThread({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.messages,
  });

  ChatMessage? get lastMessage =>
      messages.isEmpty ? null : messages.last;
}
