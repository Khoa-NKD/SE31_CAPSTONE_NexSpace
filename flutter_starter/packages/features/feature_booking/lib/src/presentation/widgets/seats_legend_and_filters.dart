import 'package:feature_booking/src/domain/entities/floor_map.dart';
import 'package:feature_booking/src/presentation/cubit/seats_selection_cubit.dart';
import 'package:feature_booking/src/presentation/cubit/seats_selection_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SeatsHeaderControls extends StatelessWidget {
  const SeatsHeaderControls({super.key, required this.state});

  final SeatsSelectionState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SeatsSelectionCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            children: [
              _SseStatusBadge(connected: state.isSseConnected),
              const Spacer(),
              SegmentedButton<SeatCategory?>(
                segments: const [
                  ButtonSegment(value: null, label: Text('Tất cả')),
                  ButtonSegment(value: SeatCategory.desk, label: Text('Bàn')),
                  ButtonSegment(value: SeatCategory.room, label: Text('Phòng')),
                ],
                selected: {state.categoryFilter},
                onSelectionChanged: (sel) => cubit.setCategoryFilter(sel.first),
              ),
            ],
          ),
        ),
        if (state.floors.length > 1)
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: state.floors.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) => ChoiceChip(
                label: Text(state.floors[index].name),
                selected: index == state.selectedFloorIndex,
                onSelected: (_) => cubit.selectFloor(index),
              ),
            ),
          ),
        const _SeatsColorLegend(),
      ],
    );
  }
}

class _SseStatusBadge extends StatelessWidget {
  const _SseStatusBadge({required this.connected});

  final bool connected;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: connected ? const Color(0xFF10B981) : Colors.amber,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          connected ? 'Đồng bộ trực tiếp' : 'Đang đồng bộ',
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }
}

class _SeatsColorLegend extends StatelessWidget {
  const _SeatsColorLegend();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Wrap(
        spacing: 12,
        runSpacing: 4,
        children: [
          _LegendDot(color: Color(0xFF10B981), label: 'Trống'),
          _LegendDot(color: Color(0xFF3B82F6), label: 'Tôi đang giữ'),
          _LegendDot(color: Color(0xFFF59E0B), label: 'Đang giữ'),
          _LegendDot(color: Color(0xFFEF4444), label: 'Đã đặt'),
          _LegendDot(color: Color(0xFF94A3B8), label: 'Bảo trì'),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(label, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}
