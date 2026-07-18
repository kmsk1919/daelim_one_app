import '../models/models.dart';

/// 서버 연동 전 단계이므로 화면 확인용 목업 데이터를 앱 메모리에 보관합니다.
/// (앱을 재시작하면 초기화됩니다.)
class MockData {
  MockData._();

  static final List<ServiceRequest> requests = [
    ServiceRequest(
      id: 6901,
      code: 'DHSD-6901',
      district: '안양',
      author: '안양관리자_1',
      title: '익일 출차시 전통시장 할인권 적용되면 안됩니다.',
      content: '1. 안양4동 노외 : 익일 출차시 전통시장 할인권 적용됨(현장 태그 & TPMS 할인 송신 둘 다 되는 것을 확인함)\n'
          '2. 삼덕공원 지하 : 익일 출차시 전통시장 할인권 적용됨(TPMS 할인 송신시 할인 되는 것을 확인함)\n'
          '3. 그외 관양동 노외, 남부노외, 박달시장2 노외, 일반가 노외 : 익일 출차시 전통시장 할인 적용되는 것을 확인함 __ 익일 출차시 전통시장 할인 적용되면 안 됨',
      status: RequestStatus.waiting,
      manager: '미배정',
      type: RequestType.etc,
      requestTypeLabel: '오류 요청',
      serviceCategory: 'TPMS',
      errorType: '10303',
      targetName: '안양4동 노외',
      targetCode: '120구1519',
      incidentAt: DateTime(2026, 7, 10, 21, 32),
      createdAt: DateTime(2026, 7, 11, 6, 37),
      attachments: [
        RequestAttachment(name: '안양4동노외 전통시장.png', size: '78KB'),
      ],
      history: [
        RequestHistoryItem(
          status: RequestStatus.waiting,
          at: DateTime(2026, 7, 11, 6, 37),
          actor: 'admin_ay1',
        ),
      ],
    ),
    ServiceRequest(
      id: 130,
      code: 'DHSD-0130',
      district: '서초',
      author: '김민석',
      title: '작업 문의사항 진행상황 확인 부탁드립니다',
      content: '지난주에 요청드린 작업 건의 진행 상황이 궁금하여 문의드립니다.',
      status: RequestStatus.waiting,
      manager: '-',
      type: RequestType.inquiry,
      createdAt: DateTime(2026, 7, 12),
    ),
    ServiceRequest(
      id: 129,
      district: '부산',
      author: '박상현',
      title: '[보안] 고객사 홈페이지 접근 관련 문의드립니다',
      content: '고객사 홈페이지 접근 권한 관련하여 문의드립니다.',
      status: RequestStatus.inProgress,
      manager: '윤보람',
      type: RequestType.tech,
      createdAt: DateTime(2026, 7, 11),
    ),
    ServiceRequest(
      id: 128,
      district: '춘천',
      author: '이서준',
      title: '한국지역정보 홈페이지 오류 관련 문의',
      content: '홈페이지 접속 시 오류가 발생합니다. 확인 부탁드립니다.',
      status: RequestStatus.inProgress,
      manager: '한지원',
      type: RequestType.system,
      createdAt: DateTime(2026, 7, 10),
    ),
    ServiceRequest(
      id: 127,
      district: '부천',
      author: '최유진',
      title: '[방문신청] 지사방문/자체설치 등 방문신청 이력',
      content: '방문설치 신청 이력을 확인하고 싶습니다.',
      status: RequestStatus.inProgress,
      manager: '김민석',
      type: RequestType.etc,
      createdAt: DateTime(2026, 7, 9),
    ),
    ServiceRequest(
      id: 126,
      district: '아산',
      author: '정하늘',
      title: '문의 회의실등 관련 문의드립니다',
      content: '회의실 예약 시스템 관련 문의입니다.',
      status: RequestStatus.waiting,
      manager: '-',
      type: RequestType.inquiry,
      createdAt: DateTime(2026, 7, 8),
    ),
    ServiceRequest(
      id: 125,
      district: '제주',
      author: '문소리',
      title: '[모니터링] 정보시스템, 방화벽, 담당, 침입 방지 등 관련 문의',
      content: '모니터링 시스템 관련 문의드립니다.',
      status: RequestStatus.done,
      manager: '이도현',
      type: RequestType.tech,
      createdAt: DateTime(2026, 7, 7),
    ),
    ServiceRequest(
      id: 124,
      district: '동대문구',
      author: '강태오',
      title: '10대 DNS 문제와 관련하여 문의드립니다',
      content: 'DNS 설정 관련 문제가 발생하여 문의드립니다.',
      status: RequestStatus.hold,
      manager: '김민석',
      type: RequestType.system,
      createdAt: DateTime(2026, 7, 6),
    ),
  ];

  static final List<BoardPost> boardPosts = [];

  // 지자체에서 오는 채팅 문의는 아래 양식을 따릅니다.
  // "[지자체_접수인] (주차장명) (원인)"
  static final List<ChatThread> chatThreads = [
    ChatThread(
      id: 1,
      name: '안양',
      subtitle: '민원지원팀',
      messages: [
        ChatMessage(
          senderName: '안양',
          text: '[안양_김민석] 안양역1노상 제어PC 및 무인정산기 서버 접속이 안 됩니다.',
          sentAt: DateTime(2026, 7, 12, 8, 5),
          isMe: false,
        ),
        ChatMessage(
          senderName: '안양',
          text: '[안양_김민석] 삼덕공원 지하주차장 정산기에서 결제가 진행되지 않습니다.',
          sentAt: DateTime(2026, 7, 12, 8, 22),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 2,
      name: '속초',
      subtitle: '민원지원팀',
      messages: [
        ChatMessage(
          senderName: '속초',
          text: '[속초_박서연] 속초해변 공영주차장 서버에러가 표출됩니다.',
          sentAt: DateTime(2026, 7, 12, 10, 8),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 3,
      name: '서초',
      subtitle: '전산팀',
      messages: [
        ChatMessage(
          senderName: '서초',
          text: '[서초_김도윤] 서초구청 노외주차장 출차 시 차단기가 늦게 열립니다.',
          sentAt: DateTime(2026, 7, 12, 9, 47),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 4,
      name: '김포',
      subtitle: '민원지원팀',
      messages: [
        ChatMessage(
          senderName: '김포',
          text: '[김포_한지민] 김포공항 노외주차장 만차 해제 시 정문과 후문 차단기가 동시 제어됩니다.',
          sentAt: DateTime(2026, 7, 11, 15, 2),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 5,
      name: '수원',
      subtitle: '전산팀',
      messages: [
        ChatMessage(
          senderName: '수원',
          text: '[수원_정소연] 수원역 환승주차장 서버에러가 표출됩니다.',
          sentAt: DateTime(2026, 7, 11, 18, 40),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 6,
      name: '화성',
      subtitle: '전산팀',
      messages: [
        ChatMessage(
          senderName: '화성',
          text: '[화성_이수민] 화성동탄 공영주차장 TPMS에 출차 차량에 대한 요금 결제 정보가 표출되지 않습니다.',
          sentAt: DateTime(2026, 7, 12, 7, 55),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 7,
      name: '부산',
      subtitle: '전산팀',
      messages: [
        ChatMessage(
          senderName: '부산',
          text: '[부산_최도윤] 부산진구 노상주차장 TPMS에 출차 차량에 대한 요금 결제 정보가 표출되지 않습니다.',
          sentAt: DateTime(2026, 7, 10, 11, 20),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 8,
      name: '아산',
      subtitle: '민원지원팀',
      messages: [
        ChatMessage(
          senderName: '아산',
          text: '[아산_정우진] 아산온천역 노상주차장 정산기에서 결제가 진행되지 않습니다.',
          sentAt: DateTime(2026, 7, 11, 13, 30),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 9,
      name: '제주',
      subtitle: '정보통신팀',
      messages: [
        ChatMessage(
          senderName: '제주',
          text: '[제주_강하은] 제주공항 노외주차장 만차 해제 시 정문과 후문 차단기가 동시 제어됩니다.',
          sentAt: DateTime(2026, 7, 11, 9, 15),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 10,
      name: '양주',
      subtitle: '정보통신팀',
      messages: [
        ChatMessage(
          senderName: '양주',
          text: '[양주_이현우] 양주 관아주차장 출차 시 차단기가 늦게 열립니다.',
          sentAt: DateTime(2026, 7, 12, 9, 12),
          isMe: false,
        ),
        ChatMessage(
          senderName: '양주',
          text: '[양주_이현우] 111가1111 차량 요금 결제했는지 확인 부탁드립니다.',
          sentAt: DateTime(2026, 7, 12, 9, 20),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 11,
      name: '남양주',
      subtitle: '전산팀',
      messages: [
        ChatMessage(
          senderName: '남양주',
          text: '[남양주_윤태호] 남양주시청 공영주차장 제어PC 및 무인정산기 서버 접속이 안 됩니다.',
          sentAt: DateTime(2026, 7, 10, 16, 44),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 12,
      name: '동대문구',
      subtitle: '민원지원팀',
      messages: [
        ChatMessage(
          senderName: '동대문구',
          text: '[동대문구_한소율] 동대문 노상주차장 222나2222 차량 요금 결제했는지 확인 부탁드립니다.',
          sentAt: DateTime(2026, 7, 11, 11, 5),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 13,
      name: '서산',
      subtitle: '전산팀',
      messages: [
        ChatMessage(
          senderName: '서산',
          text: '[서산_최민재] 서산터미널 공영주차장 출차 시 차단기가 늦게 열립니다.',
          sentAt: DateTime(2026, 7, 10, 14, 27),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 14,
      name: '부천',
      subtitle: '민원지원팀',
      messages: [
        ChatMessage(
          senderName: '부천',
          text: '[부천_임가은] 부천역 노외주차장 서버에러가 표출됩니다.',
          sentAt: DateTime(2026, 7, 9, 17, 52),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 15,
      name: '춘천',
      subtitle: '정보통신팀',
      messages: [
        ChatMessage(
          senderName: '춘천',
          text: '[춘천_배지호] 춘천명동 공영주차장 TPMS에 출차 차량에 대한 요금 결제 정보가 표출되지 않습니다.',
          sentAt: DateTime(2026, 7, 9, 10, 33),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 16,
      name: '평택',
      subtitle: '전산팀',
      messages: [
        ChatMessage(
          senderName: '평택',
          text: '[평택_오하늘] 평택역 노상주차장 정산기에서 결제가 진행되지 않습니다.',
          sentAt: DateTime(2026, 7, 8, 15, 40),
          isMe: false,
        ),
      ],
    ),
    ChatThread(
      id: 17,
      name: '파주',
      subtitle: '민원지원팀',
      messages: [
        ChatMessage(
          senderName: '파주',
          text: '[파주_신동혁] 파주운정 공영주차장 만차 해제 시 정문과 후문 차단기가 동시 제어됩니다.',
          sentAt: DateTime(2026, 7, 8, 9, 18),
          isMe: false,
        ),
      ],
    ),
  ];
}
