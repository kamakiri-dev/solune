import 'auto_refresh_config.dart';

/// 表示中の地点の予報を、自動で更新するか（要件定義書 7.12）。
///
/// 1地点分だけを判断する。[lastFetchedAt] はその地点の前回の取得時刻で、
/// 一度も取れていなければ null。[now] とは同じ形の時刻（どちらも世界標準時など）で渡す。
///
/// 更新中（[isRefreshing] が true）なら、二重に通信しないよう false を返す。
bool shouldAutoRefresh({
  required DateTime? lastFetchedAt,
  required DateTime now,
  required bool isRefreshing,
}) {
  if (isRefreshing) return false;
  if (lastFetchedAt == null) return true;
  return now.difference(lastFetchedAt) >= autoRefreshInterval;
}
