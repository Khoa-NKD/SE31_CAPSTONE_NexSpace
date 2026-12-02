/// Formats how long ago [time] was, relative to [now], in Vietnamese.
/// [now] is a parameter (not `DateTime.now()`) so the function stays pure
/// and testable.
String timeAgo(DateTime time, {required DateTime now}) {
  final elapsed = now.difference(time);
  if (elapsed.inMinutes < 1) return 'vừa xong';
  if (elapsed.inHours < 1) return '${elapsed.inMinutes} phút trước';
  if (elapsed.inDays < 1) return '${elapsed.inHours} giờ trước';
  if (elapsed.inDays < 30) return '${elapsed.inDays} ngày trước';
  final local = time.toLocal();
  return '${local.day}/${local.month}/${local.year}';
}
