import 'package:feature_workspaces/src/domain/entities/workspace_search.dart';
import 'package:feature_workspaces/src/domain/entities/workspace_summary.dart';

class PreferenceMatchResult {
  const PreferenceMatchResult({
    this.score = 0,
    this.isMatch = false,
    this.hasActivePreferences = false,
    this.reasons = const <String>[],
  });

  final int score;
  final bool isMatch;
  final bool hasActivePreferences;
  final List<String> reasons;
}

class ParsedPreferenceDistrict {
  const ParsedPreferenceDistrict({
    required this.raw,
    required this.district,
    required this.province,
    required this.normalizedDistrict,
    required this.normalizedProvince,
  });

  final String raw;
  final String district;
  final String province;
  final String normalizedDistrict;
  final String normalizedProvince;
}

const Map<String, String> _viCharFold = {
  'à': 'a',
  'á': 'a',
  'ạ': 'a',
  'ả': 'a',
  'ã': 'a',
  'â': 'a',
  'ầ': 'a',
  'ấ': 'a',
  'ậ': 'a',
  'ẩ': 'a',
  'ẫ': 'a',
  'ă': 'a',
  'ằ': 'a',
  'ắ': 'a',
  'ặ': 'a',
  'ẳ': 'a',
  'ẵ': 'a',
  'è': 'e',
  'é': 'e',
  'ẹ': 'e',
  'ẻ': 'e',
  'ẽ': 'e',
  'ê': 'e',
  'ề': 'e',
  'ế': 'e',
  'ệ': 'e',
  'ể': 'e',
  'ễ': 'e',
  'ì': 'i',
  'í': 'i',
  'ị': 'i',
  'ỉ': 'i',
  'ĩ': 'i',
  'ò': 'o',
  'ó': 'o',
  'ọ': 'o',
  'ỏ': 'o',
  'õ': 'o',
  'ô': 'o',
  'ồ': 'o',
  'ố': 'o',
  'ộ': 'o',
  'ổ': 'o',
  'ỗ': 'o',
  'ơ': 'o',
  'ờ': 'o',
  'ớ': 'o',
  'ợ': 'o',
  'ở': 'o',
  'ỡ': 'o',
  'ù': 'u',
  'ú': 'u',
  'ụ': 'u',
  'ủ': 'u',
  'ũ': 'u',
  'ư': 'u',
  'ừ': 'u',
  'ứ': 'u',
  'ự': 'u',
  'ử': 'u',
  'ữ': 'u',
  'ỳ': 'y',
  'ý': 'y',
  'ỵ': 'y',
  'ỷ': 'y',
  'ỹ': 'y',
  'đ': 'd',
};

String normalizeVietnamese(String? text) {
  if (text == null || text.isEmpty) return '';
  final lower = text.toLowerCase();
  final buffer = StringBuffer();
  for (final rune in lower.runes) {
    final ch = String.fromCharCode(rune);
    buffer.write(_viCharFold[ch] ?? ch);
  }
  return buffer
      .toString()
      .replaceAll(RegExp(r'[^a-z0-9\s]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

ParsedPreferenceDistrict parsePreferenceDistrict(String item) {
  final match = RegExp(r'^(.*?)(?:\s*\((.*?)\))?$').firstMatch(item);
  final district = (match?.group(1) ?? item).trim();
  final province = (match?.group(2) ?? '').trim();
  return ParsedPreferenceDistrict(
    raw: item,
    district: district,
    province: province,
    normalizedDistrict: normalizeVietnamese(district),
    normalizedProvince: normalizeVietnamese(province),
  );
}

bool hasConfiguredPreferences(WorkspacePersonalPreferences? pref) {
  if (pref == null) return false;
  return pref.districts.isNotEmpty ||
      pref.budgetMin != null ||
      pref.budgetMax != null ||
      (pref.resourceCategory != null && pref.resourceCategory != 'ANY') ||
      (pref.noiseLevel != null && pref.noiseLevel!.isNotEmpty) ||
      (pref.purpose != null && pref.purpose!.isNotEmpty);
}

PreferenceMatchResult calculateWorkspacePreferenceScore(
  WorkspaceSummary workspace,
  WorkspacePersonalPreferences? pref,
) {
  if (!hasConfiguredPreferences(pref)) {
    return const PreferenceMatchResult();
  }
  final activePref = pref!;
  var score = 0;
  final reasons = <String>[];

  final wsCityNorm = normalizeVietnamese(workspace.city);
  final wsDistrictNorm = normalizeVietnamese(workspace.district);
  final wsAddressNorm = normalizeVietnamese(
    workspace.streetAddress ?? workspace.address,
  );
  final wsNameNorm = normalizeVietnamese(workspace.name);
  final combined = '$wsDistrictNorm $wsCityNorm $wsAddressNorm $wsNameNorm';

  if (activePref.districts.isNotEmpty) {
    var matchedDistrict = false;
    var matchedProvince = false;
    for (final rawDist in activePref.districts) {
      final parsed = parsePreferenceDistrict(rawDist);
      if (parsed.normalizedDistrict.isNotEmpty &&
          (wsDistrictNorm.contains(parsed.normalizedDistrict) ||
              (wsDistrictNorm.isNotEmpty &&
                  parsed.normalizedDistrict.contains(wsDistrictNorm)) ||
              combined.contains(parsed.normalizedDistrict))) {
        matchedDistrict = true;
        reasons.add('Khu vực ${parsed.district}');
        break;
      }
      if (parsed.normalizedProvince.isNotEmpty &&
          (wsCityNorm.contains(parsed.normalizedProvince) ||
              (wsCityNorm.isNotEmpty &&
                  parsed.normalizedProvince.contains(wsCityNorm)) ||
              combined.contains(parsed.normalizedProvince))) {
        matchedProvince = true;
      }
    }
    if (matchedDistrict) {
      score += 100;
    } else if (matchedProvince) {
      score += 40;
      reasons.add('Tỉnh / Thành phố phù hợp');
    }
  }

  final price = workspace.pricePerHour;
  if (price != null &&
      price > 0 &&
      (activePref.budgetMin != null || activePref.budgetMax != null)) {
    final min = activePref.budgetMin ?? 0;
    final max = activePref.budgetMax ?? double.infinity;
    if (price >= min && price <= max) {
      score += 50;
      reasons.add('Khoảng giá phù hợp');
    } else if (price < min && price >= min * 0.7) {
      score += 25;
      reasons.add('Mức giá tiết kiệm');
    }
  }

  if (activePref.resourceCategory == 'DESK') {
    if (workspace.category == WorkspaceCategory.coworkingHub ||
        workspace.category == WorkspaceCategory.businessLounge) {
      score += 40;
      reasons.add('Loại không gian bàn làm việc');
    }
  } else if (activePref.resourceCategory == 'ROOM') {
    if (workspace.category == WorkspaceCategory.servicedOffice ||
        workspace.category == WorkspaceCategory.creativeStudio) {
      score += 40;
      reasons.add('Loại không gian phòng riêng / studio');
    }
  }

  final descNorm = normalizeVietnamese(workspace.description);
  if (activePref.noiseLevel == 'QUIET' &&
      (descNorm.contains('yen tinh') ||
          descNorm.contains('tap trung') ||
          descNorm.contains('quiet'))) {
    score += 15;
  } else if (activePref.noiseLevel == 'LIVELY' &&
      (descNorm.contains('soi dong') ||
          descNorm.contains('ket noi') ||
          descNorm.contains('cong dong'))) {
    score += 15;
  }

  if (activePref.purpose == 'FREELANCE' &&
      (descNorm.contains('freelance') ||
          descNorm.contains('ca nhan') ||
          descNorm.contains('linh hoat'))) {
    score += 15;
  } else if (activePref.purpose == 'STUDY' &&
      (descNorm.contains('hoc') ||
          descNorm.contains('sinh vien') ||
          descNorm.contains('doc sach'))) {
    score += 15;
  } else if (activePref.purpose == 'TEAM_WORK' &&
      (descNorm.contains('nhom') ||
          descNorm.contains('team') ||
          descNorm.contains('du an'))) {
    score += 15;
  }

  return PreferenceMatchResult(
    score: score,
    isMatch: score > 0,
    hasActivePreferences: true,
    reasons: reasons,
  );
}

List<WorkspaceSummary> sortWorkspacesByPreferences(
  List<WorkspaceSummary> workspaces,
  WorkspacePersonalPreferences? pref,
) {
  if (!hasConfiguredPreferences(pref)) return workspaces;
  final copy = List<WorkspaceSummary>.from(workspaces);
  copy.sort((a, b) {
    final scoreA = calculateWorkspacePreferenceScore(a, pref).score;
    final scoreB = calculateWorkspacePreferenceScore(b, pref).score;
    if (scoreB != scoreA) return scoreB.compareTo(scoreA);

    final ratingA = a.rating ?? 0;
    final ratingB = b.rating ?? 0;
    if (ratingB != ratingA) return ratingB.compareTo(ratingA);

    return (b.reviewsCount ?? 0).compareTo(a.reviewsCount ?? 0);
  });
  return copy;
}
