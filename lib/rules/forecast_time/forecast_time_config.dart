// 予報の時刻の表示の設定（要件定義書 7.13）。
// 「昨日 22:00時点の予報」の形の文を、頭の文字とうしろの文字に分けて置いている。

/// 予報を取れた日が昨日のとき、時刻の前に付ける文字（「昨日」のあとに半角スペース）。
const String forecastTimeYesterdayPrefix = '昨日 ';

/// 時刻のうしろに付ける文字。
const String forecastTimeSuffix = '時点の予報';
