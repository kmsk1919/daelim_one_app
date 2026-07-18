import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../data/app_session.dart';
import '../data/districts.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/logout_action.dart';

/// 새 요청 등록 화면 (PC 웹의 "새 요청 등록" 화면 기준)
/// 실제 서버 연동 전이므로 등록 시 목업 데이터 목록에 추가되는 방식으로 동작합니다.
class NewRequestScreen extends StatefulWidget {
  const NewRequestScreen({super.key});

  @override
  State<NewRequestScreen> createState() => _NewRequestScreenState();
}

class _NewRequestScreenState extends State<NewRequestScreen> {
  final _formKey = GlobalKey<FormState>();

  RequestType _selectedType = RequestType.system;

  String _district = kDistricts.first;
  String _managerType = '시스템관리자';
  final _managerNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  XFile? _pickedFile;
  bool _submitting = false;

  static const _managerTypes = ['시스템관리자', '담당자', '민원담당자'];

  @override
  void dispose() {
    _managerNameController.dispose();
    _phoneController.dispose();
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _pickDistrict() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.card,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => _DistrictPickerSheet(current: _district),
    );
    if (selected != null && mounted) {
      setState(() => _district = selected);
    }
  }

  Future<void> _pickAttachment() async {
    try {
      final file =
          await ImagePicker().pickImage(source: ImageSource.gallery);
      if (file != null && mounted) {
        setState(() => _pickedFile = file);
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('갤러리를 여는 중 문제가 발생했습니다.')),
      );
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _submitting = true);
    await Future.delayed(const Duration(milliseconds: 400));

    final nextId = (MockData.requests.isEmpty
            ? 100
            : MockData.requests.map((r) => r.id).reduce((a, b) => a > b ? a : b)) +
        1;

    final now = DateTime.now();
    final phone = _phoneController.text.trim();

    List<RequestAttachment> attachments = [];
    if (_pickedFile != null) {
      int bytes = 0;
      try {
        bytes = await _pickedFile!.length();
      } catch (_) {
        bytes = 0;
      }
      final sizeLabel =
          bytes > 0 ? '${(bytes / 1024).round()}KB' : '알 수 없음';
      attachments = [
        RequestAttachment(name: _pickedFile!.name, size: sizeLabel),
      ];
    }

    MockData.requests.insert(
      0,
      ServiceRequest(
        id: nextId,
        district: _district,
        author: _managerNameController.text.trim().isEmpty
            ? '담당자'
            : _managerNameController.text.trim(),
        title: _titleController.text.trim(),
        content: _contentController.text.trim(),
        status: RequestStatus.waiting,
        manager: '-',
        type: _selectedType,
        createdAt: now,
        managerType: _managerType,
        phone: phone.isEmpty ? null : phone,
        attachments: attachments,
        history: [
          RequestHistoryItem(
            status: RequestStatus.waiting,
            at: now,
            actor: AppSession.userName,
            note: '요청 등록',
          ),
        ],
      ),
    );

    if (!mounted) return;
    setState(() => _submitting = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('요청이 등록되었습니다.')),
    );

    _managerNameController.clear();
    _phoneController.clear();
    _titleController.clear();
    _contentController.clear();
    setState(() {
      _pickedFile = null;
      _district = kDistricts.first;
      _managerType = '시스템관리자';
      _selectedType = RequestType.system;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('새 요청 등록'),
        actions: const [LogoutAction()],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const _SectionLabel('요청 유형 선택'),
            const SizedBox(height: 10),
            _TypeSelector(
              selected: _selectedType,
              onChanged: (t) => setState(() => _selectedType = t),
            ),
            const SizedBox(height: 24),

            Row(
              children: const [
                _SectionLabel('요청 상세 입력'),
                SizedBox(width: 8),
                _RequiredTag(),
              ],
            ),
            const SizedBox(height: 12),

            _FieldLabel('지자체명'),
            const SizedBox(height: 6),
            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: _pickDistrict,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.inputFill,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.inputBorder),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _district,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const Icon(Icons.keyboard_arrow_down,
                        color: AppColors.textHint, size: 20),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),

            _FieldLabel('담당자 유형'),
            const SizedBox(height: 6),
            _Dropdown(
              value: _managerType,
              items: _managerTypes,
              onChanged: (v) => setState(() => _managerType = v!),
            ),
            const SizedBox(height: 14),

            _FieldLabel('담당자 이름'),
            const SizedBox(height: 6),
            TextFormField(
              controller: _managerNameController,
              decoration: const InputDecoration(hintText: '담당자 이름을 입력하세요'),
            ),
            const SizedBox(height: 14),

            _FieldLabel('전화번호'),
            const SizedBox(height: 6),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(hintText: "010-0000-0000"),
            ),
            const SizedBox(height: 14),

            _FieldLabel('첨부파일'),
            const SizedBox(height: 6),
            OutlinedButton.icon(
              onPressed: _pickAttachment,
              icon: Icon(_pickedFile != null
                  ? Icons.check_circle
                  : Icons.photo_library_outlined),
              label: Text(
                _pickedFile != null ? _pickedFile!.name : '갤러리에서 파일 선택',
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 14),

            Row(
              children: const [
                _FieldLabel('제목'),
                SizedBox(width: 4),
                _RequiredTag(),
              ],
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(hintText: '제목을 입력하세요'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? '제목을 입력하세요' : null,
            ),
            const SizedBox(height: 14),

            Row(
              children: const [
                _FieldLabel('내용'),
                SizedBox(width: 4),
                _RequiredTag(),
              ],
            ),
            const SizedBox(height: 6),
            Container(
              decoration: BoxDecoration(
                color: AppColors.inputFill,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.inputBorder),
              ),
              child: Column(
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    child: Row(
                      children: const [
                        Icon(Icons.format_bold,
                            size: 16, color: AppColors.textHint),
                        SizedBox(width: 10),
                        Icon(Icons.format_italic,
                            size: 16, color: AppColors.textHint),
                        SizedBox(width: 10),
                        Icon(Icons.format_underline,
                            size: 16, color: AppColors.textHint),
                        SizedBox(width: 10),
                        Icon(Icons.format_list_bulleted,
                            size: 16, color: AppColors.textHint),
                        SizedBox(width: 10),
                        Icon(Icons.link, size: 16, color: AppColors.textHint),
                      ],
                    ),
                  ),
                  const Divider(height: 1, color: AppColors.inputBorder),
                  TextFormField(
                    controller: _contentController,
                    maxLines: 6,
                    decoration: const InputDecoration(
                      hintText: '문의하실 내용을 입력해주세요.',
                      border: InputBorder.none,
                      fillColor: Colors.transparent,
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? '내용을 입력하세요' : null,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.statusWaiting.withOpacity(0.12),
                borderRadius: BorderRadius.circular(8),
                border:
                    Border.all(color: AppColors.statusWaiting.withOpacity(0.4)),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline,
                      size: 16, color: AppColors.statusWaiting),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '등록하신 요청은 담당자 확인 후 순차적으로 처리되며, 처리 현황은 전체 요청 목록에서 확인하실 수 있습니다.',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _submitting ? null : _submit,
              child: _submitting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                  : const Text('등록'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _TypeSelector extends StatelessWidget {
  final RequestType selected;
  final ValueChanged<RequestType> onChanged;

  const _TypeSelector({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: RequestType.values.map((type) {
        final isSelected = type == selected;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => onChanged(type),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primaryBlue.withOpacity(0.15)
                      : AppColors.card,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primaryBlue
                        : AppColors.cardBorder,
                    width: isSelected ? 1.6 : 1,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      type.icon,
                      color: isSelected
                          ? AppColors.primaryBlueLight
                          : AppColors.textSecondary,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      type.label,
                      style: TextStyle(
                        fontSize: 12,
                        color: isSelected
                            ? AppColors.textPrimary
                            : AppColors.textSecondary,
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _Dropdown extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _Dropdown(
      {required this.value, required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.inputFill,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          dropdownColor: AppColors.card,
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 15,
        fontWeight: FontWeight.w700,
      ),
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

class _RequiredTag extends StatelessWidget {
  const _RequiredTag();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.statusHold.withOpacity(0.15),
        borderRadius: BorderRadius.circular(4),
      ),
      child: const Text(
        '필수',
        style: TextStyle(
          color: AppColors.statusHold,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// 지자체 선택 바텀시트 - 기본 드롭다운 대신 검색이 가능한 단순한 목록으로 표시합니다.
class _DistrictPickerSheet extends StatefulWidget {
  final String current;
  const _DistrictPickerSheet({required this.current});

  @override
  State<_DistrictPickerSheet> createState() => _DistrictPickerSheetState();
}

class _DistrictPickerSheetState extends State<_DistrictPickerSheet> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items =
        kDistricts.where((d) => d.contains(_query.trim())).toList();

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 10, bottom: 6),
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.cardBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 4, 20, 12),
              child: Text(
                '지자체 선택',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _searchController,
                autofocus: false,
                onChanged: (v) => setState(() => _query = v),
                style: const TextStyle(
                    color: AppColors.textPrimary, fontSize: 14),
                decoration: const InputDecoration(
                  hintText: '지자체 검색',
                  prefixIcon:
                      Icon(Icons.search, size: 18, color: AppColors.textHint),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 360,
              child: items.isEmpty
                  ? const Center(
                      child: Text(
                        '검색 결과가 없습니다',
                        style: TextStyle(
                            color: AppColors.textHint, fontSize: 12.5),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const Divider(
                          height: 1, color: AppColors.cardBorder),
                      itemBuilder: (context, index) {
                        final d = items[index];
                        final selected = d == widget.current;
                        return ListTile(
                          title: Text(
                            d,
                            style: TextStyle(
                              color: selected
                                  ? AppColors.primaryBlueLight
                                  : AppColors.textPrimary,
                              fontWeight: selected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                          trailing: selected
                              ? const Icon(Icons.check,
                                  color: AppColors.primaryBlueLight, size: 18)
                              : null,
                          onTap: () => Navigator.of(context).pop(d),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
