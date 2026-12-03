import 'package:feature_workspaces/src/domain/entities/workspace_detail.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';
import 'package:feature_workspaces/src/domain/utils/operating_hours_helper.dart';
import 'package:feature_workspaces/src/domain/utils/preference_scoring.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('normalizeVietnamese strips diacritics and normalizes đ', () {
    expect(
      normalizeVietnamese('Quận Hải Châu, Đà Nẵng'),
      'quan hai chau da nang',
    );
  });

  test(
    'sortWorkspacesByPreferences ranks matching district & budget first',
    () {
      const wsA = WorkspaceSummary(
        id: 1,
        name: 'Hub Sơn Trà',
        district: 'Sơn Trà',
        city: 'Đà Nẵng',
        pricePerHour: 120000,
        rating: 4.9,
        category: WorkspaceCategory.businessLounge,
      );
      const wsB = WorkspaceSummary(
        id: 2,
        name: 'Hub Hải Châu',
        district: 'Hải Châu',
        city: 'Đà Nẵng',
        pricePerHour: 60000,
        rating: 4.5,
        category: WorkspaceCategory.coworkingHub,
      );
      const pref = WorkspacePersonalPreferences(
        districts: ['Hải Châu (Đà Nẵng)'],
        budgetMin: 40000,
        budgetMax: 80000,
        resourceCategory: 'DESK',
      );

      final sorted = sortWorkspacesByPreferences([wsA, wsB], pref);
      expect(sorted.first.id, 2);

      final scoreB = calculateWorkspacePreferenceScore(wsB, pref);
      expect(scoreB.score, greaterThanOrEqualTo(190));
      expect(scoreB.reasons, contains('Khoảng giá phù hợp'));
    },
  );

  test('coversOperatingHours handles closesNextDay overnight slots', () {
    const hours = [
      WorkspaceOperatingHour(
        dayOfWeek: 5,
        openTime: '18:00',
        closeTime: '02:00',
        closesNextDay: true,
      ),
    ];
    // 2026-12-04 is Friday (weekday 5)
    expect(
      coversOperatingHours(
        hours,
        DateTime(2026, 12, 4, 21, 0),
        DateTime(2026, 12, 5, 1, 0),
      ),
      isTrue,
    );
    expect(
      coversOperatingHours(
        hours,
        DateTime(2026, 12, 4, 21, 0),
        DateTime(2026, 12, 5, 3, 0),
      ),
      isFalse,
    );
  });

  test('holidayBookingError catches overlap with holiday period', () {
    final err = holidayBookingError(
      holidayPeriods: const [
        WorkspaceHolidayPeriod(
          code: 'NEW_YEAR',
          name: 'Tết Dương lịch',
          start: '2027-01-01T00:00:00',
          end: '2027-01-02T00:00:00',
        ),
      ],
      holidayCodes: const ['NEW_YEAR'],
      holidaySchedules: const [],
      holidayCalendarThroughYear: 2027,
      from: DateTime(2027, 1, 1, 9, 0),
      to: DateTime(2027, 1, 1, 12, 0),
    );
    expect(err, contains('Tết Dương lịch'));
  });
}
