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

## [2026-12-26] ingest | 1つのラベルの中で同じ変数を2回更新した

`x` が2になるという予想に反して、変換器がエラーを出した。[ラベルの規則](label-rules.md)を作り、[状態とステップ](steps.md)からリンクした。

## [2026-12-26] ingest | if の枝の中にラベルを置いた

`if` の直後の文が前のラベルに属するという予想に反して、変換器がエラーを出した。[ラベルの規則](label-rules.md)に、`if` の決まりを足した。

## [2026-12-26] ingest | if の書き方をまとめた

`if_syntax` ですべての枝を動かし、[PlusCal の if](pluscal-if.md)を作った。[ラベルの規則](label-rules.md)からもリンクした。

## [2026-12-26] ingest | with なしで値を入れ替えた

値が入れ替わるという予想に反して、`x` も `y` も1になる反例が出た。[with と更新の順番](pluscal-with.md)を作り、[ラベルの規則](label-rules.md)からリンクした。

## [2026-12-26] ingest | with の書き方をまとめた

「with と更新の順番」のページを、[PlusCal の with](pluscal-with.md) と[更新の順番](update-order.md)に分けた。`with_syntax` を動かし、`with` の書き方と制限を足した。

## [2026-12-26] ingest | while の書き方をまとめた

`while_syntax` を動かし、[PlusCal の while](pluscal-while.md)を作った。[ラベルの規則](label-rules.md)に、`while` の直前のラベルの決まりを足した。1周ごとの状態の数は、次に予想してから確かめる。

## [2026-12-26] ingest | while の状態を数えた

4つという予想に対して、異なる状態は5つだった。[PlusCal の while](pluscal-while.md)に1周ごとの状態の数え方を足し、[状態とステップ](steps.md)の疑問を1つ解いた。
