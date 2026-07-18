# Service Desk 앱 - 실행 방법

`android/` 플랫폼 폴더까지 포함해서 프로젝트를 전부 만들어 두었습니다. 이제
Android Studio에서 이 폴더(`service_desk_app`)를 바로 열어서 작업하면 됩니다.
(별도로 `flutter create`를 실행할 필요 없습니다.)

## 실행 순서

1. Android Studio 실행 → **Open** → `service_desk_app` 폴더 선택
2. 처음 열면 `android/local.properties` 파일이 없다는 안내가 뜰 수 있는데,
   Android Studio가 설치된 Flutter SDK 경로를 자동으로 채워서 생성해 줍니다.
   (직접 만들어야 한다면 `android/local.properties`에
   `flutter.sdk=C:\\src\\flutter` 처럼 본인의 Flutter SDK 경로를 한 줄 적으면 됩니다.)
3. 우측 상단 **Pub get** 클릭 (또는 터미널에서 `flutter pub get`)
4. 에뮬레이터/기기 선택 후 ▶ 실행

## 지금까지 구현한 내용

- 로그인 화면 (`lib/screens/login_screen.dart`)
  - PC 웹 버전 로그인 화면 레이아웃 반영
  - 좌측 상단 로고 문구 **"대흥정보" → "Service Desk"** 로 변경 (앱 이름/런처 라벨도 Service Desk로 설정)
  - 아이디/비밀번호 입력 후 로그인 시 목업(mock) 처리로 다음 화면 이동 (실제 서버 연동 없음)
- 로그인 후 진입하는 메인 화면 셸 (`lib/screens/home_shell.dart`)
  - PC 웹의 좌측 메뉴(새 요청 / 지자체 게시판 / 전체 요청 목록 / 전체 채팅)를
    모바일에서는 하단 내비게이션 바 4개 탭으로 구성
- 새 요청 등록 화면 (`lib/screens/new_request_screen.dart`)
  - 요청 유형(시스템/기술/문의/기타) 선택 카드 + 지자체명/담당자유형/담당자이름/
    전화번호/첨부파일/제목/내용 입력 폼
  - 등록 시 목업 데이터 목록(전체 요청 목록)에 실제로 추가됨
- 지자체 게시판 화면 (`lib/screens/board_screen.dart`, `board_post_editor_screen.dart`)
  - 게시글이 없을 때 PC 화면과 동일한 빈 상태 문구 표시
  - "글쓰기"로 새 글 작성 시 목록에 바로 반영
- 전체 요청 목록 화면 (`lib/screens/request_list_screen.dart`)
  - 검색 + 상태별(대기/진행중/완료/보류) 필터 칩
  - 항목 탭 시 상세 내용 바텀시트로 확인
- 전체 채팅 화면 (`lib/screens/chat_list_screen.dart`, `chat_detail_screen.dart`)
  - 채팅방 목록 → 탭하면 1:1 대화 화면, 메시지 전송(로컬 상태) 가능
- 공통 색상/테마 (`lib/theme/app_theme.dart`), 데이터 모델 (`lib/models/models.dart`),
  목업 데이터 (`lib/data/mock_data.dart`)
- Android 플랫폼 프로젝트 (`android/`) - 패키지명 `com.example.service_desk_app`,
  Gradle Kotlin DSL, AGP 9.0.1 / Kotlin 2.3.20 / Gradle 9.1.0 기준

모든 화면은 실제 서버 없이 앱 메모리 안의 목업 데이터로 동작합니다
(앱을 재시작하면 등록했던 내용은 초기화됩니다).

## 다음 단계 (미구현)

- 실제 백엔드 API 연동 (지금은 목업 데이터)
- 앱 아이콘 교체 (현재는 Flutter 기본 아이콘)
- 첨부파일 실제 업로드/전송 기능
