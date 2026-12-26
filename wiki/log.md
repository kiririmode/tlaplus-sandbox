# wiki の履歴

## [2026-12-20] ingest | lost_update を動かした

2つのプロセスによる更新が失われる反例を確かめ、[ラベルと割り込み](labels.md)を作った。

## [2026-12-20] ingest | ステップと TLC モジュールを調べた

ラベルの数を変えた2つの仕様を比べ、[状態とステップ](steps.md)と [TLC モジュール](tlc-module.md)を作った。「歩」という語を「ステップ」に統一し、[ラベルと割り込み](labels.md)も直した。

## [2026-12-26] ingest | EXTENDS Integers の意味を調べた

`EXTENDS Integers` がないと `+` を使えないことを確かめ、[標準モジュールの読み込み](extends.md)を作った。[TLC モジュール](tlc-module.md)からもリンクした。

## [2026-12-26] ingest | TLC の統計の読み方を調べた

`two_labels` の状態のつながりを出力して Found と Distinct の差を確かめ、[TLC の統計の読み方](state-counts.md)を作った。[状態とステップ](steps.md)からもリンクした。

## [2026-12-26] ingest | lost_update に出る記法をまとめた

`lost_update` の書き方を上から順に説明する [PlusCal の記法の読み方](pluscal-notation.md)を作った。[ラベルと割り込み](labels.md)からもリンクした。

## [2026-12-26] ingest | atomic_update を動かした

「1つのラベルの中は atomic なので、反例は出ない」という予想どおりの結果になった。[ラベルと割り込み](labels.md)の疑問を1つ解き、確認済みにした。
