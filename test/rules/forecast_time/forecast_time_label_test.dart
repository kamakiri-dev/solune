import 'package:flutter_test/flutter_test.dart';
import 'package:solune/rules/forecast_time/forecast_time_label.dart';

// 要件定義書 7.13「予報の時刻の表示」の例の表を1行＝1テストにしている（3件）。
// 日付は架空のもの（今日＝1月10日）。
// 時刻はその地点の壁掛け時計の時刻として、UTC の形に入れる（lib/core と同じ）。

/// 今の時刻：1月10日 8:00。
/// 1/9 22:00 からは10時間しかたっていないので、24時間の差ではなく
/// 日付で「昨日」と数えていることも確かめられる。
final _now = DateTime.utc(2026, 1, 10, 8);

void main() {
  group('forecastTimeLabelOf（予報の時刻の表示）', () {
    test('1/10 7:05 → 「7:05時点の予報」（今日は時刻だけ）', () {
      expect(
        forecastTimeLabelOf(
          fetchedAt: DateTime.utc(2026, 1, 10, 7, 5),
          now: _now,
        ),
        '7:05時点の予報',
      );
    });

    test('1/9 22:00 → 「昨日 22:00時点の予報」', () {
      expect(
        forecastTimeLabelOf(fetchedAt: DateTime.utc(2026, 1, 9, 22), now: _now),
        '昨日 22:00時点の予報',
      );
    });

    test('1/8 22:00 → 「1/8 22:00時点の予報」（昨日より前は日付）', () {
      expect(
        forecastTimeLabelOf(fetchedAt: DateTime.utc(2026, 1, 8, 22), now: _now),
        '1/8 22:00時点の予報',
      );
    });
  });
}
