import 'package:flutter_test/flutter_test.dart';
import 'package:solune/rules/saved_forecast/saved_forecast.dart';

// 要件定義書 7.13「保存データを使うかどうか」の「例」の表を
// 1行＝1テストにしている（5件）。日付は架空のもの（今日＝1月10日）。

final _today = _january(10);
final _tomorrow = _january(11);

/// 1月 [day] 日。
DateTime _january(int day) => DateTime.utc(2026, 1, day);

/// 1月 [first] 日から 1月 [last] 日までの、1日ごとの日付（両端を含む）。
List<DateTime> _januaryDays(int first, int last) => [
  for (var day = first; day <= last; day++) _january(day),
];

void main() {
  group('shouldUseSavedForecast（保存データを使うかどうか）', () {
    test('1/9〜1/15 で 1/10（今日） → 保存データを表示する', () {
      expect(
        shouldUseSavedForecast(
          savedDates: _januaryDays(9, 15),
          targetDate: _today,
        ),
        isTrue,
      );
    });

    test('1/9〜1/15 で 1/11（明日） → 保存データを表示する', () {
      expect(
        shouldUseSavedForecast(
          savedDates: _januaryDays(9, 15),
          targetDate: _tomorrow,
        ),
        isTrue,
      );
    });

    test('1/3〜1/9 で 1/10（今日） → エラーの画面', () {
      expect(
        shouldUseSavedForecast(
          savedDates: _januaryDays(3, 9),
          targetDate: _today,
        ),
        isFalse,
      );
    });

    test('1/4〜1/10 で 1/11（明日） → エラーの画面（今日のタブは表示できる）', () {
      final savedDates = _januaryDays(4, 10);
      expect(
        shouldUseSavedForecast(savedDates: savedDates, targetDate: _tomorrow),
        isFalse,
      );
      expect(
        shouldUseSavedForecast(savedDates: savedDates, targetDate: _today),
        isTrue,
      );
    });

    test('なし（一度も取れていない）で 1/10（今日） → エラーの画面', () {
      expect(
        shouldUseSavedForecast(savedDates: const [], targetDate: _today),
        isFalse,
      );
    });
  });
}
