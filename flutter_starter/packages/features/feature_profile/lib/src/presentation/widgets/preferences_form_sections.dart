import 'package:feature_profile/src/domain/entities/customer_preferences.dart';
import 'package:feature_profile/src/presentation/cubit/preferences_cubit.dart';
import 'package:feature_profile/src/presentation/cubit/preferences_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PreferencesOptionSelectors extends StatelessWidget {
  const PreferencesOptionSelectors({super.key, required this.state});

  final PreferencesState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PreferencesCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownButtonFormField<ResourceCategoryPreference>(
          initialValue: state.resourceCategory,
          decoration: const InputDecoration(
            labelText: 'Loại không gian ưu tiên',
          ),
          items: const [
            DropdownMenuItem(
              value: ResourceCategoryPreference.any,
              child: Text('Bất kỳ'),
            ),
            DropdownMenuItem(
              value: ResourceCategoryPreference.desk,
              child: Text('Bàn làm việc (Desk)'),
            ),
            DropdownMenuItem(
              value: ResourceCategoryPreference.room,
              child: Text('Phòng họp / Riêng tư (Room)'),
            ),
          ],
          onChanged: (value) {
            if (value != null) cubit.setResourceCategory(value);
          },
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<NoiseLevelPreference?>(
          initialValue: state.noiseLevel,
          decoration: const InputDecoration(labelText: 'Mức độ yên tĩnh'),
          items: const [
            DropdownMenuItem(value: null, child: Text('Không giới hạn')),
            DropdownMenuItem(
              value: NoiseLevelPreference.quiet,
              child: Text('Yên tĩnh (Quiet)'),
            ),
            DropdownMenuItem(
              value: NoiseLevelPreference.moderate,
              child: Text('Vừa phải (Moderate)'),
            ),
            DropdownMenuItem(
              value: NoiseLevelPreference.lively,
              child: Text('Năng động (Lively)'),
            ),
          ],
          onChanged: cubit.setNoiseLevel,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<BookingPurposePreference?>(
          initialValue: state.purpose,
          decoration: const InputDecoration(labelText: 'Mục đích sử dụng'),
          items: const [
            DropdownMenuItem(value: null, child: Text('Chưa chọn')),
            DropdownMenuItem(
              value: BookingPurposePreference.study,
              child: Text('Học tập'),
            ),
            DropdownMenuItem(
              value: BookingPurposePreference.freelance,
              child: Text('Làm việc cá nhân'),
            ),
            DropdownMenuItem(
              value: BookingPurposePreference.teamWork,
              child: Text('Làm việc nhóm'),
            ),
            DropdownMenuItem(
              value: BookingPurposePreference.meeting,
              child: Text('Họp / Gặp khách'),
            ),
            DropdownMenuItem(
              value: BookingPurposePreference.event,
              child: Text('Sự kiện / Workshop'),
            ),
            DropdownMenuItem(
              value: BookingPurposePreference.other,
              child: Text('Khác'),
            ),
          ],
          onChanged: cubit.setPurpose,
        ),
      ],
    );
  }
}

class PreferencesBudgetFields extends StatelessWidget {
  const PreferencesBudgetFields({
    super.key,
    required this.minController,
    required this.maxController,
  });

  final TextEditingController minController;
  final TextEditingController maxController;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PreferencesCubit>();
    void update() {
      cubit.setBudget(
        min: double.tryParse(minController.text.trim()),
        max: double.tryParse(maxController.text.trim()),
      );
    }

    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: minController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Ngân sách từ (VND)'),
            onChanged: (_) => update(),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: TextField(
            controller: maxController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Đến tối đa (VND)'),
            onChanged: (_) => update(),
          ),
        ),
      ],
    );
  }
}
