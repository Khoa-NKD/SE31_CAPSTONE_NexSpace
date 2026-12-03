import 'package:feature_workspaces/src/domain/entities/workspace_detail.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';

const Map<String, String> vietnamHolidayNames = {
  'NEW_YEAR': 'Tết Dương lịch',
  'LUNAR_NEW_YEAR': 'Tết Nguyên đán',
  'HUNG_KINGS': 'Giỗ Tổ Hùng Vương',
  'REUNIFICATION': 'Ngày Chiến thắng',
  'LABOUR_DAY': 'Quốc tế Lao động',
  'NATIONAL_DAY': 'Quốc khánh',
};

String formatLocalTimestamp(DateTime dt) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${dt.year}-${two(dt.month)}-${two(dt.day)}T'
      '${two(dt.hour)}:${two(dt.minute)}:00';
}

bool coversOperatingHours(
  List<WorkspaceOperatingHour> hours,
  DateTime from,
  DateTime to,
) {
  if (hours.isEmpty || !to.isAfter(from)) return false;

  final windows = <({DateTime from, DateTime to})>[];
  var day = DateTime(
    from.year,
    from.month,
    from.day,
  ).subtract(const Duration(days: 1));
  final endDay = DateTime(to.year, to.month, to.day);

  while (!day.isAfter(endDay)) {
    final match = hours.where((h) => h.dayOfWeek == day.weekday);
    if (match.isNotEmpty) {
      final row = match.first;
      if (!row.isClosed) {
        if (row.is24Hours) {
          windows.add((from: day, to: day.add(const Duration(days: 1))));
        } else if (row.openTime != null && row.closeTime != null) {
          final openParts = row.openTime!.split(':');
          final closeParts = row.closeTime!.split(':');
          if (openParts.length >= 2 && closeParts.length >= 2) {
            final oh = int.tryParse(openParts[0]) ?? 0;
            final om = int.tryParse(openParts[1]) ?? 0;
            final ch = int.tryParse(closeParts[0]) ?? 0;
            final cm = int.tryParse(closeParts[1]) ?? 0;
            final startWin = DateTime(day.year, day.month, day.day, oh, om);
            var endWin = DateTime(day.year, day.month, day.day, ch, cm);
            if (row.closesNextDay || !endWin.isAfter(startWin)) {
              endWin = endWin.add(const Duration(days: 1));
            }
            windows.add((from: startWin, to: endWin));
          }
        }
      }
    }
    day = day.add(const Duration(days: 1));
  }

  windows.sort((a, b) => a.from.compareTo(b.from));
  var covered = from;
  for (final window in windows) {
    if (window.from.isAfter(covered)) break;
    if (window.to.isAfter(covered)) {
      covered = window.to;
    }
    if (!covered.isBefore(to)) return true;
  }
  return false;
}

String? holidayBookingError({
  required List<WorkspaceHolidayPeriod> holidayPeriods,
  required List<String> holidayCodes,
  required List<WorkspaceHolidaySchedule> holidaySchedules,
  required int? holidayCalendarThroughYear,
  required DateTime from,
  required DateTime to,
}) {
  for (final period in holidayPeriods) {
    final pStart = DateTime.tryParse(period.start);
    final pEnd = DateTime.tryParse(period.end);
    if (pStart != null &&
        pEnd != null &&
        from.isBefore(pEnd) &&
        to.isAfter(pStart)) {
      return 'Không gian nghỉ ${period.name} trong khoảng thời gian đã chọn.';
    }
  }

  const variableHolidays = {'LUNAR_NEW_YEAR', 'HUNG_KINGS', 'NATIONAL_DAY'};
  final hasUncoveredHoliday = holidayCodes.any(
    (code) =>
        variableHolidays.contains(code) &&
        !holidaySchedules.any((item) => item.code == code),
  );
  final checkYear = to.subtract(const Duration(milliseconds: 1)).year;
  if (hasUncoveredHoliday &&
      holidayCalendarThroughYear != null &&
      checkYear > holidayCalendarThroughYear) {
    return 'Lịch nghỉ lễ của năm này chưa được cập nhật. Vui lòng chọn khoảng thời gian khác.';
  }
  return null;
}

String dayOfWeekLabel(int dayOfWeek) => switch (dayOfWeek) {
  1 => 'Thứ Hai',
  2 => 'Thứ Ba',
  3 => 'Thứ Tư',
  4 => 'Thứ Năm',
  5 => 'Thứ Sáu',
  6 => 'Thứ Bảy',
  7 => 'Chủ Nhật',
  _ => 'Ngày $dayOfWeek',
};

String workspaceCategoryLabel(WorkspaceCategory category) => switch (category) {
  WorkspaceCategory.coworkingHub => 'Co-working Hub',
  WorkspaceCategory.businessLounge => 'Business Lounge',
  WorkspaceCategory.creativeStudio => 'Creative Studio',
  WorkspaceCategory.servicedOffice => 'Văn phòng dịch vụ',
  WorkspaceCategory.other => 'Không gian khác',
};
