// 自動更新の判断の設定（要件定義書 7.12）。

/// 前回の取得からこの時間以上たっていたら、自動で更新する（ちょうどの時間も含む）。
const Duration autoRefreshInterval = Duration(minutes: 30);
