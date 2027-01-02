/// 予報の取得に失敗したとき、保存データを表示するか（要件定義書 7.13）。
///
/// [savedDates] は保存データに入っている予報の日付の一覧で、
/// 一度も取れていなければ空のリスト。[targetDate] は表示する日。
/// どちらもその地点の日付で渡す。
///
/// 表示する日が入っていれば、古くても true（保存データを表示する）。
/// 入っていなければ false（エラーの画面を出す）。
/// 1日分だけを判断するので、今日のタブと明日のタブは別々に呼ぶ。
bool shouldUseSavedForecast({
  required List<DateTime> savedDates,
  required DateTime targetDate,
}) => savedDates.any((date) => _isSameDate(date, targetDate));

/// 年・月・日が同じか（時刻は見ない）。
bool _isSameDate(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
