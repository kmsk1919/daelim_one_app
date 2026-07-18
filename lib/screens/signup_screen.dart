import 'package:flutter/material.dart';

import '../data/districts.dart';
import '../theme/app_theme.dart';

/// 회원가입 화면
/// PC 웹 버전의 회원가입 화면 레이아웃을 기준으로 제작.
/// 좌측 상단 로고 문구는 로그인 화면과 동일하게 "Service Desk"로 표기.
/// 백엔드 연동 전이므로 가입 처리는 목업(mock)입니다.
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final _idController = TextEditingController();
  final _pwController = TextEditingController();
  final _pwConfirmController = TextEditingController();
  final _nameController = TextEditingController();
  final _deptController = TextEditingController();
  final _telController = TextEditingController();
  final _mobileController = TextEditingController();
  final _faxController = TextEditingController();
  final _emailController = TextEditingController();
  final _kakaoController = TextEditingController();

  String? _district;
  bool _submitting = false;

  static const _districts = kDistricts;

  @override
  void dispose() {
    _idController.dispose();
    _pwController.dispose();
    _pwConfirmController.dispose();
    _nameController.dispose();
    _deptController.dispose();
    _telController.dispose();
    _mobileController.dispose();
    _faxController.dispose();
    _emailController.dispose();
    _kakaoController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _submitting = true);
    // TODO: 실제 API 연동 시 이 부분을 서버 회원가입 호출로 교체
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _submitting = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('회원가입이 완료되었습니다. 로그인해주세요.')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // 좌측 상단 로고 영역 (로그인 화면과 동일)
            Positioned(
              top: 16,
              left: 16,
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/icon/app_icon.png',
                      width: 32,
                      height: 32,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Service Desk',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),

            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 64, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back,
                            color: AppColors.textPrimary),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        '회원가입',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _RequiredFieldLabel('아이디'),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _idController,
                            decoration: const InputDecoration(
                              hintText: '영문/숫자 4~20자',
                            ),
                            validator: (v) => (v == null || v.trim().length < 4)
                                ? '아이디를 4자 이상 입력하세요'
                                : null,
                          ),
                          const SizedBox(height: 14),

                          _RequiredFieldLabel('비밀번호'),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _pwController,
                            obscureText: true,
                            decoration:
                                const InputDecoration(hintText: '비밀번호 입력'),
                            validator: (v) => (v == null || v.length < 8)
                                ? '비밀번호를 8자 이상 입력하세요'
                                : null,
                          ),
                          const SizedBox(height: 14),

                          _RequiredFieldLabel('비밀번호 확인'),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _pwConfirmController,
                            obscureText: true,
                            decoration:
                                const InputDecoration(hintText: '비밀번호 재입력'),
                            validator: (v) => (v != _pwController.text)
                                ? '비밀번호가 일치하지 않습니다'
                                : null,
                          ),
                          const SizedBox(height: 14),

                          _RequiredFieldLabel('이름'),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _nameController,
                            decoration:
                                const InputDecoration(hintText: '이름을 입력하세요'),
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? '이름을 입력하세요'
                                : null,
                          ),
                          const SizedBox(height: 14),

                          _RequiredFieldLabel('소속 지자체'),
                          const SizedBox(height: 6),
                          _DistrictDropdown(
                            value: _district,
                            items: _districts,
                            onChanged: (v) => setState(() => _district = v),
                          ),
                          const SizedBox(height: 14),

                          const _FieldLabel('소속 (부서명)'),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _deptController,
                            decoration: const InputDecoration(hintText: '부서명'),
                          ),
                          const SizedBox(height: 14),

                          const _FieldLabel('유선전화'),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _telController,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                                hintText: '02-000-0000'),
                          ),
                          const SizedBox(height: 14),

                          const _FieldLabel('무선전화'),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _mobileController,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                                hintText: '010-0000-0000'),
                          ),
                          const SizedBox(height: 14),

                          const _FieldLabel('팩스'),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _faxController,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                                hintText: '02-000-0000'),
                          ),
                          const SizedBox(height: 14),

                          const _FieldLabel('이메일'),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                                hintText: 'email@example.com'),
                          ),
                          const SizedBox(height: 14),

                          const _FieldLabel('카카오 계정'),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _kakaoController,
                            decoration:
                                const InputDecoration(hintText: '카카오톡 ID'),
                          ),
                          const SizedBox(height: 22),

                          ElevatedButton(
                            onPressed: _submitting ? null : _submit,
                            child: _submitting
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.person_add_alt_1, size: 18),
                                      SizedBox(width: 8),
                                      Text('회원가입'),
                                    ],
                                  ),
                          ),
                          const SizedBox(height: 16),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                '이미 계정이 있으신가요? ',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 12.5,
                                ),
                              ),
                              GestureDetector(
                                onTap: () => Navigator.of(context).pop(),
                                child: const Text(
                                  '로그인',
                                  style: TextStyle(
                                    color: AppColors.primaryBlueLight,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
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

class _DistrictDropdown extends StatelessWidget {
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _DistrictDropdown({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      initialValue: value,
      validator: (_) => value == null ? '소속 지자체를 선택하세요' : null,
      builder: (state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.inputFill,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: state.hasError
                      ? AppColors.statusHold
                      : AppColors.inputBorder,
                ),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: value,
                  isExpanded: true,
                  hint: const Text('선택',
                      style: TextStyle(
                          color: AppColors.textHint, fontSize: 13)),
                  dropdownColor: AppColors.card,
                  style: const TextStyle(
                      color: AppColors.textPrimary, fontSize: 14),
                  items: items
                      .map((e) =>
                          DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) {
                    onChanged(v);
                    state.didChange(v);
                  },
                ),
              ),
            ),
            if (state.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4),
                child: Text(
                  state.errorText ?? '',
                  style: const TextStyle(
                      color: AppColors.statusHold, fontSize: 11.5),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 12.5,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _RequiredFieldLabel extends StatelessWidget {
  final String text;
  const _RequiredFieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
        ),
        children: const [
          TextSpan(
            text: ' *',
            style: TextStyle(
              color: AppColors.statusHold,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
