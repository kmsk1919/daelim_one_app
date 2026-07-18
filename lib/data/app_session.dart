/// 로그인한 사용자 정보를 앱 메모리에 보관합니다.
/// 백엔드 연동 전이므로 로그인 화면에서 입력한 아이디를 기준으로
/// 간단히 채워지는 목업(mock) 세션입니다.
class AppSession {
  AppSession._();

  static String userId = 'mskim';
  static String userName = '김민석';

  static void login(String id) {
    userId = id;
    userName = _nameFor(id);
  }

  static String _nameFor(String id) {
    switch (id) {
      case 'mskim':
        return '김민석';
      default:
        return id;
    }
  }
}
