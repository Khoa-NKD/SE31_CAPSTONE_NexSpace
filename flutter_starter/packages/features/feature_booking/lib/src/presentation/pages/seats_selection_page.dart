import 'package:core/module.dart';
import 'package:feature_booking/src/domain/entities/booking.dart';
import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:feature_booking/src/domain/utils/resource_status_helper.dart';
import 'package:feature_booking/src/presentation/cubit/seats_selection_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/seats_selection_state.dart';
import 'package:feature_booking/src/presentation/widgets/floor_plan_2d_canvas.dart';
import 'package:feature_booking/src/presentation/widgets/seat_preview_sheet.dart';
import 'package:feature_booking/src/presentation/widgets/seats_legend_and_filters.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:ui_kit/ui_kit.dart';

class SeatsSelectionPage extends StatelessWidget {
  const SeatsSelectionPage({
    super.key,
    required this.workspaceId,
    required this.startTime,
    required this.endTime,
    this.priceType = PriceType.hourly,
  });

  final int workspaceId;
  final String startTime;
  final String endTime;
  final PriceType priceType;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SeatsSelectionCubit>()
        ..initialize(
          workspaceId: workspaceId,
          startTime: startTime,
          endTime: endTime,
          priceType: priceType,
        ),
      child: const _SeatsSelectionView(),
    );
  }
}

class _SeatsSelectionView extends StatelessWidget {
  const _SeatsSelectionView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SeatsSelectionCubit, SeatsSelectionState>(
      listenWhen: (prev, curr) =>
          prev.sseNotice != curr.sseNotice ||
          prev.errorMessage != curr.errorMessage,
      listener: (context, state) {
        final msg = state.sseNotice ?? state.errorMessage;
        if (msg != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(msg)));
          context.read<SeatsSelectionCubit>().clearMessages();
        }
      },
      builder: (context, state) {
        final cubit = context.read<SeatsSelectionCubit>();
        return Scaffold(
          appBar: AppBar(
            title: const Text('Chọn chỗ ngồi & Phòng'),
            actions: [
              IconButton(
                onPressed: cubit.refreshAvailability,
                icon: const Icon(Icons.refresh),
              ),
              IconButton(
                onPressed: () => cubit.setViewMode(
                  state.viewMode == SeatsViewMode.map2d
                      ? SeatsViewMode.list
                      : SeatsViewMode.map2d,
                ),
                icon: Icon(
                  state.viewMode == SeatsViewMode.map2d
                      ? Icons.view_list_outlined
                      : Icons.grid_view_outlined,
                ),
              ),
            ],
          ),
          body: _SeatsBody(state: state),
          bottomSheet: SeatPreviewBottomPanel(
            state: state,
            onClear: cubit.clearSelection,
          ),
        );
      },
    );
  }
}

class _SeatsBody extends StatelessWidget {
  const _SeatsBody({required this.state});

  final SeatsSelectionState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SeatsSelectionCubit>();
    if (state.isLoading && state.floors.isEmpty) {
      return const LoadingView();
    }
    if (state.errorMessage != null && state.floors.isEmpty) {
      return ErrorView(
        message: state.errorMessage!,
        onRetry: cubit.refreshAvailability,
      );
    }
    if (state.floors.isEmpty) {
      return const EmptyView(message: 'Chưa có sơ đồ tầng cho không gian này.');
    }

    final activeFloor = state.floors[state.selectedFloorIndex];
    return Column(
      children: [
        SeatsHeaderControls(state: state),
        Expanded(
          child: state.viewMode == SeatsViewMode.map2d
              ? FloorPlan2dCanvas(
                  floor: activeFloor,
                  availabilityById: state.availabilityByResourceId,
                  selectedResourceId: state.selectedResource?.id,
                  categoryFilter: state.categoryFilter,
                  onTapResource: cubit.selectResource,
                )
              : _SeatsListBody(floor: activeFloor, state: state),
        ),
      ],
    );
  }
}

class _SeatsListBody extends StatelessWidget {
  const _SeatsListBody({required this.floor, required this.state});

  final FloorPlanLayout floor;
  final SeatsSelectionState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SeatsSelectionCubit>();
    final money = NumberFormat('#,##0', 'vi_VN');
    final resources = state.categoryFilter == null
        ? floor.resources
        : floor.resources
              .where((r) => r.category == state.categoryFilter)
              .toList();

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 140),
      itemCount: resources.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final node = resources[index];
        final eff = resolveEffectiveStatus(
          node,
          state.availabilityByResourceId[node.id],
        );
        final selected = state.selectedResource?.id == node.id;
        return Card(
          color: selected
              ? Theme.of(context).colorScheme.primaryContainer
              : null,
          child: ListTile(
            title: Text('${node.name} (${node.code})'),
            subtitle: Text(
              '${node.zoneName ?? floor.name}'
              '${node.pricePerHour != null ? ' • ${money.format(node.pricePerHour)}đ/h' : ''}',
            ),
            trailing: Chip(
              label: Text(
                eff.available ? 'Trống' : eff.status.name.toUpperCase(),
              ),
            ),
            enabled: eff.available,
            onTap: () => cubit.selectResource(node),
          ),
        );
      },
    );
  }
}
