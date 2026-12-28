import 'forecast_time_config.dart';

/// 分をそろえるけた数（5分 → 「05」）。
const int _minuteDigits = 2;

/// 最後に予報を取れた時刻の文を作る（要件定義書 7.13）。
///
/// [fetchedAt]（最後に取れた時刻）と [now]（今の時刻）は、どちらもその地点の時刻で渡す。
/// 取れた日が今日なら時刻だけ、昨日なら「昨日」、それより前なら日付を頭に付ける。
/// 「今日」「昨日」は日付で数える（24時間の差ではない）。
///
/// 例（今日が 1/10）：1/10 7:05 → 「7:05時点の予報」、
/// 1/9 22:00 → 「昨日 22:00時点の予報」、1/8 22:00 → 「1/8 22:00時点の予報」
String forecastTimeLabelOf({
  required DateTime fetchedAt,
  required DateTime now,
}) {
  final minute = fetchedAt.minute.toString().padLeft(_minuteDigits, '0');
  final time = '${fetchedAt.hour}:$minute';
  return '${_datePrefixOf(fetchedAt, now)}$time$forecastTimeSuffix';
}

/// 時刻の前に付ける、日付の部分。今日なら何も付けない。
String _datePrefixOf(DateTime fetchedAt, DateTime now) {
  if (_isSameDate(fetchedAt, now)) return '';
  // 日に 1 を引いた日付を作ると、月初めは前の月の最後の日になる。
  final yesterday = DateTime.utc(now.year, now.month, now.day - 1);
  if (_isSameDate(fetchedAt, yesterday)) return forecastTimeYesterdayPrefix;
  return '${fetchedAt.month}/${fetchedAt.day} ';
}

/// 年・月・日が同じか（時刻は見ない）。
bool _isSameDate(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
