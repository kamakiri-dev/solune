import 'package:flutter_test/flutter_test.dart';
import 'package:solune/rules/auto_refresh/auto_refresh.dart';

// 要件定義書 7.12 の「例」の表を1行＝1テストにしている（4件）。
// 日付は架空の 1月10日。今は 8:00。

final _now = _at(8, 0);

/// 1月10日の [hour] 時 [minute] 分。
DateTime _at(int hour, int minute) => DateTime.utc(2026, 1, 10, hour, minute);

void main() {
  group('shouldAutoRefresh（自動更新の判断）', () {
    test('前回の取得なし → 更新する', () {
      expect(
        shouldAutoRefresh(lastFetchedAt: null, now: _now, isRefreshing: false),
        isTrue,
      );
    });

    test('前回 7:31（29分後） → 更新しない', () {
      expect(
        shouldAutoRefresh(
          lastFetchedAt: _at(7, 31),
          now: _now,
          isRefreshing: false,
        ),
        isFalse,
      );
    });

    test('前回 7:30（ちょうど30分後） → 更新する', () {
      expect(
        shouldAutoRefresh(
          lastFetchedAt: _at(7, 30),
          now: _now,
          isRefreshing: false,
        ),
        isTrue,
      );
    });

    test('前回 7:00・更新中 → 何もしない', () {
      expect(
        shouldAutoRefresh(
          lastFetchedAt: _at(7, 0),
          now: _now,
          isRefreshing: true,
        ),
        isFalse,
      );
    });
  });
}
