import 'package:core/module.dart';
import 'package:feature_profile/src/presentation/cubit/preferences_cubit.dart';
import 'package:feature_profile/src/presentation/cubit/preferences_state.dart';
import 'package:feature_profile/src/presentation/widgets/preferences_form_sections.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ui_kit/ui_kit.dart';

const List<String> _defaultDistricts = [
  'Hải Châu',
  'Thanh Khê',
  'Sơn Trà',
  'Ngũ Hành Sơn',
  'Liên Chiểu',
  'Cẩm Lệ',
  'Hòa Vang',
];

class PreferencesPage extends StatelessWidget {
  const PreferencesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PreferencesCubit>()..load(),
      child: const _PreferencesView(),
    );
  }
}

class _PreferencesView extends StatefulWidget {
  const _PreferencesView();

  @override
  State<_PreferencesView> createState() => _PreferencesViewState();
}

class _PreferencesViewState extends State<_PreferencesView> {
  final _minBudgetController = TextEditingController();
  final _maxBudgetController = TextEditingController();
  bool _budgetSynced = false;

  @override
  void dispose() {
    _minBudgetController.dispose();
    _maxBudgetController.dispose();
    super.dispose();
  }

  void _syncBudgetControllers(PreferencesState state) {
    if (_budgetSynced) return;
    _minBudgetController.text = state.budgetMin?.toInt().toString() ?? '';
    _maxBudgetController.text = state.budgetMax?.toInt().toString() ?? '';
    _budgetSynced = true;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PreferencesCubit, PreferencesState>(
      listenWhen: (prev, curr) =>
          prev.loaded != curr.loaded ||
          prev.errorMessage != curr.errorMessage ||
          prev.successMessage != curr.successMessage,
      listener: (context, state) {
        if (state.loaded != null) {
          _syncBudgetControllers(state);
        }
        final message = state.errorMessage ?? state.successMessage;
        if (message != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(message)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Sở thích không gian'),
            actions: [
              TextButton(
                onPressed: state.isSaving
                    ? null
                    : () {
                        _minBudgetController.clear();
                        _maxBudgetController.clear();
                        context.read<PreferencesCubit>().resetPreferences();
                      },
                child: const Text('Đặt lại'),
              ),
            ],
          ),
          body: state.isLoading
              ? const LoadingView()
              : _PreferencesBody(
                  state: state,
                  minController: _minBudgetController,
                  maxController: _maxBudgetController,
                ),
        );
      },
    );
  }
}

class _PreferencesBody extends StatelessWidget {
  const _PreferencesBody({
    required this.state,
    required this.minController,
    required this.maxController,
  });

  final PreferencesState state;
  final TextEditingController minController;
  final TextEditingController maxController;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PreferencesCubit>();
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Quận / Khu vực ưu tiên (tối đa 5)',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _defaultDistricts
              .map(
                (district) => FilterChip(
                  label: Text(district),
                  selected: state.selectedDistricts.contains(district),
                  onSelected: (_) => cubit.toggleDistrict(district),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),
        PreferencesOptionSelectors(state: state),
        const SizedBox(height: 20),
        PreferencesBudgetFields(
          minController: minController,
          maxController: maxController,
        ),
        const SizedBox(height: 24),
        FilledButton(
          onPressed: state.isSaving ? null : cubit.save,
          child: state.isSaving
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Lưu sở thích'),
        ),
      ],
    );
  }
}
