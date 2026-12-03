import 'package:core/module.dart';
import 'package:feature_profile/src/domain/entities/customer_profile.dart';
import 'package:feature_profile/src/domain/validators/profile_validators.dart';
import 'package:feature_profile/src/presentation/cubit/profile_cubit.dart';
import 'package:feature_profile/src/presentation/cubit/profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProfileCubit>()..loadProfile(),
      child: const _EditProfileForm(),
    );
  }
}

class _EditProfileForm extends StatefulWidget {
  const _EditProfileForm();

  @override
  State<_EditProfileForm> createState() => _EditProfileFormState();
}

class _EditProfileFormState extends State<_EditProfileForm> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _birthDateController = TextEditingController();
  final _avatarController = TextEditingController();
  ProfileGender? _gender;
  bool _initialized = false;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _birthDateController.dispose();
    _avatarController.dispose();
    super.dispose();
  }

  void _syncFromProfile(CustomerProfile profile) {
    if (_initialized) return;
    _firstNameController.text = profile.firstName ?? '';
    _lastNameController.text = profile.lastName ?? '';
    _phoneController.text = profile.phone ?? '';
    _birthDateController.text = profile.birthDate ?? '';
    _avatarController.text = profile.avatar ?? '';
    _gender = profile.gender;
    _initialized = true;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listenWhen: (prev, curr) =>
          curr.profile != prev.profile ||
          curr.errorMessage != prev.errorMessage ||
          curr.successMessage != prev.successMessage,
      listener: (context, state) {
        if (state.profile != null) {
          _syncFromProfile(state.profile!);
        }
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
          context.read<ProfileCubit>().clearMessages();
        } else if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.pop(true);
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Chỉnh sửa hồ sơ')),
          body: state.isLoading && state.profile == null
              ? const LoadingView()
              : _EditProfileFields(
                  formKey: _formKey,
                  firstNameController: _firstNameController,
                  lastNameController: _lastNameController,
                  phoneController: _phoneController,
                  birthDateController: _birthDateController,
                  avatarController: _avatarController,
                  gender: _gender,
                  isSaving: state.isSaving,
                  onPickBirthDate: _pickBirthDate,
                  onGenderChanged: (value) => setState(() => _gender = value),
                  onSubmit: _submit,
                ),
        );
      },
    );
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final yesterday = now.subtract(const Duration(days: 1));
    final parsed = DateTime.tryParse(_birthDateController.text);
    final selected = await showDatePicker(
      context: context,
      initialDate: parsed ?? DateTime(2000, 1, 1),
      firstDate: DateTime(1920),
      lastDate: yesterday,
    );
    if (selected != null) {
      final month = selected.month.toString().padLeft(2, '0');
      final day = selected.day.toString().padLeft(2, '0');
      _birthDateController.text = '${selected.year}-$month-$day';
    }
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await context.read<ProfileCubit>().updateProfile(
      firstName: _firstNameController.text,
      lastName: _lastNameController.text,
      phone: _phoneController.text,
      birthDate: _birthDateController.text,
      gender: _gender,
      avatar: _avatarController.text,
    );
  }
}

class _EditProfileFields extends StatelessWidget {
  const _EditProfileFields({
    required this.formKey,
    required this.firstNameController,
    required this.lastNameController,
    required this.phoneController,
    required this.birthDateController,
    required this.avatarController,
    required this.gender,
    required this.isSaving,
    required this.onPickBirthDate,
    required this.onGenderChanged,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController phoneController;
  final TextEditingController birthDateController;
  final TextEditingController avatarController;
  final ProfileGender? gender;
  final bool isSaving;
  final VoidCallback onPickBirthDate;
  final ValueChanged<ProfileGender?> onGenderChanged;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: firstNameController,
              decoration: const InputDecoration(labelText: 'Họ và tên đệm *'),
              validator: (v) => ProfileValidators.validateFirstName(v ?? ''),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: lastNameController,
              decoration: const InputDecoration(labelText: 'Tên'),
              validator: (v) =>
                  ProfileValidators.validateLastNameOptional(v ?? ''),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Số điện thoại'),
              validator: (v) =>
                  ProfileValidators.validatePhoneOptional(v ?? ''),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: birthDateController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'Ngày sinh (YYYY-MM-DD)',
                suffixIcon: IconButton(
                  onPressed: onPickBirthDate,
                  icon: const Icon(Icons.calendar_today_outlined),
                ),
              ),
              onTap: onPickBirthDate,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<ProfileGender>(
              initialValue: gender,
              decoration: const InputDecoration(labelText: 'Giới tính'),
              items: const [
                DropdownMenuItem(value: ProfileGender.male, child: Text('Nam')),
                DropdownMenuItem(
                  value: ProfileGender.female,
                  child: Text('Nữ'),
                ),
                DropdownMenuItem(
                  value: ProfileGender.other,
                  child: Text('Khác'),
                ),
              ],
              onChanged: onGenderChanged,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: avatarController,
              keyboardType: TextInputType.url,
              decoration: const InputDecoration(
                labelText: 'URL ảnh đại diện (tuỳ chọn)',
              ),
              validator: (v) =>
                  ProfileValidators.validateAvatarUrlOptional(v ?? ''),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: isSaving ? null : onSubmit,
              child: isSaving
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Lưu thay đổi'),
            ),
          ],
        ),
      ),
    );
  }
}
