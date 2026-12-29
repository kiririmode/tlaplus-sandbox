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

## [2026-12-29] ingest | 列と集合の書き方をまとめた

教材の「A Duplication Checker」に入る前に、`sequence_syntax` と `set_syntax` を動かし、[列](sequences.md)と[集合](sets.md)を作った。[標準モジュールの読み込み](extends.md)からもリンクし、[一覧](index.md)に足した。

## [2026-12-29] ingest | 重複を調べる仕様の状態を数えた

5つという予想に対して、異なる状態は6つだった。[PlusCal の while](pluscal-while.md)に、最後の状態は `pc` だけが違うことを足した。[状態とステップ](steps.md)には、状態に `pc` も含むことを足し、[列](sequences.md)からリンクした。

## [2026-12-29] ingest | 最初の状態を複数にする書き方をまとめた

教材の「Testing More Inputs」に入る前に、`if_syntax` を動かし直し、[最初の状態を複数にする](initial-states.md)を作った。[PlusCal の with](pluscal-with.md)からもリンクした。

## [2026-12-29] ingest | 調べる列を2通りにした

異なる状態は12で、`is_unique` は `FALSE` と `TRUE` になるという予想どおりの結果になった。[最初の状態を複数にする](initial-states.md)に結果と、次の疑問を足した。

## [2026-12-29] ingest | 1000個の最初の状態から始めた

2002という予想に対して、異なる状態は1002だった。[最初の状態を複数にする](initial-states.md)に状態の合流を足し、疑問を1つ解いた。[TLC の統計の読み方](state-counts.md)には、Found が2002になる理由を足した。

## [2026-12-29] ingest | 直積の書き方をまとめた

教材の「10,000 starting states」に入る前に、`product_syntax` を動かし、[直積](cartesian-product.md)を作った。[集合](sets.md)からもリンクした。

## [2026-12-29] ingest | 10,000の列を調べた

予想は立てずに検査した。最初の状態は10,000、異なる状態は60,000だった。[最初の状態を複数にする](initial-states.md)と[直積](cartesian-product.md)に結果を足した。

## [2026-12-29] ingest | 不変条件の書き方をまとめた

`type_invariant` を動かし、[不変条件](invariants.md)を作った。[PlusCal の記法の読み方](pluscal-notation.md)と[最初の状態を複数にする](initial-states.md)からもリンクした。

## [2026-12-29] ingest | 成り立たない不変条件を検査した

反例の `seq` は `<<1, 1, 1, 1>>` になるという予想どおりの結果になった。反例に並ぶ状態は3つだった。[不変条件](invariants.md)に結果を足した。

## [2026-12-29] ingest | is_unique の正しさをすべての状態で検査した

エラーなしで終わるという予想に反して、最初の状態で条件が破れた。[不変条件](invariants.md)に結果と、残った疑問を足した。

## [2026-12-29] ingest | 終わった状態だけで正しさを検査した

`Terminating => IsCorrect` という案を試すと、不変条件に使えない式だというエラーが出た。`pc = "Done"` を使うと、エラーなしで検査が終わった。[不変条件](invariants.md)に書き方と理由を足し、[最初の状態を複数にする](initial-states.md)の疑問を1つ解いた。

## [2026-12-29] ingest | 未確認のページをすべて確認済みにした

ユーザーが次の15ページを読んで確かめたので、確認済みにした。[列](sequences.md)、[集合](sets.md)、[直積](cartesian-product.md)、[最初の状態を複数にする](initial-states.md)、[不変条件](invariants.md)、[PlusCal の記法の読み方](pluscal-notation.md)、[ラベルの規則](label-rules.md)、[PlusCal の if](pluscal-if.md)、[PlusCal の with](pluscal-with.md)、[PlusCal の while](pluscal-while.md)、[更新の順番](update-order.md)、[状態とステップ](steps.md)、[TLC の統計の読み方](state-counts.md)、[標準モジュールの読み込み](extends.md)、[TLC モジュール](tlc-module.md)。
