import 'package:flutter/material.dart';

class TimeRangeSelection {
  const TimeRangeSelection({required this.start, required this.end});
  const TimeRangeSelection.cleared() : start = null, end = null;

  final DateTime? start;
  final DateTime? end;

  bool get isCleared => start == null || end == null;
}

class WorkspaceTimePickerSheet extends StatefulWidget {
  const WorkspaceTimePickerSheet({
    super.key,
    this.initialStart,
    this.initialEnd,
    this.onLoadCalendar,
  });

  final DateTime? initialStart;
  final DateTime? initialEnd;
  final Future<void> Function(String fromIsoDate, String toIsoDate)?
  onLoadCalendar;

  @override
  State<WorkspaceTimePickerSheet> createState() =>
      _WorkspaceTimePickerSheetState();
}

class _WorkspaceTimePickerSheetState extends State<WorkspaceTimePickerSheet> {
  late DateTime _date;
  late TimeOfDay _startTime;
  late TimeOfDay _endTime;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _date = widget.initialStart ?? now;
    _startTime = widget.initialStart != null
        ? TimeOfDay.fromDateTime(widget.initialStart!)
        : const TimeOfDay(hour: 9, minute: 0);
    _endTime = widget.initialEnd != null
        ? TimeOfDay.fromDateTime(widget.initialEnd!)
        : const TimeOfDay(hour: 12, minute: 0);
    widget.onLoadCalendar?.call(
      _isoDate(_date),
      _isoDate(_date.add(const Duration(days: 30))),
    );
  }

  String _isoDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Chọn ngày & khung giờ sử dụng',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.calendar_today_outlined),
            title: const Text('Ngày'),
            subtitle: Text(_isoDate(_date)),
            onTap: _pickDate,
          ),
          Row(
            children: [
              Expanded(
                child: ListTile(
                  leading: const Icon(Icons.schedule),
                  title: const Text('Bắt đầu'),
                  subtitle: Text(_startTime.format(context)),
                  onTap: () => _pickTime(isStart: true),
                ),
              ),
              Expanded(
                child: ListTile(
                  leading: const Icon(Icons.schedule_outlined),
                  title: const Text('Kết thúc'),
                  subtitle: Text(_endTime.format(context)),
                  onTap: () => _pickTime(isStart: false),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              TextButton(
                onPressed: () => Navigator.of(
                  context,
                ).pop(const TimeRangeSelection.cleared()),
                child: const Text('Xoá khung giờ'),
              ),
              const Spacer(),
              FilledButton(onPressed: _confirm, child: const Text('Xác nhận')),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date.isBefore(now) ? now : _date,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 90)),
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  Future<void> _pickTime({required bool isStart}) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: isStart ? _startTime : _endTime,
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startTime = picked;
        } else {
          _endTime = picked;
        }
      });
    }
  }

  void _confirm() {
    final start = DateTime(
      _date.year,
      _date.month,
      _date.day,
      _startTime.hour,
      _startTime.minute,
    );
    var end = DateTime(
      _date.year,
      _date.month,
      _date.day,
      _endTime.hour,
      _endTime.minute,
    );
    if (!end.isAfter(start)) {
      end = end.add(const Duration(days: 1));
    }
    Navigator.of(context).pop(TimeRangeSelection(start: start, end: end));
  }
}
