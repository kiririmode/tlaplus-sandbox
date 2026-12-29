---
status: 未確認
updated: 2026-12-29
---

# 最初の状態を複数にする

## 今の理解

PlusCal の `variables` では変数の最初の値を2通りの書き方で決める。

| 書き方 | 意味 |
| --- | --- |
| `x = 1` | 最初の値は1である |
| `x \in {1, 5}` | 最初の値は、[集合](sets.md) `{1, 5}` の要素のどれかである |

`\in` で書くと、集合の要素ごとに最初の[状態](steps.md)が1つできる。TLC はそのすべてから検査を始める。どれか1つでも条件に反する状態に着けば、反例を出す。

`\in` は、いろいろな入力を1回の検査で調べたいときに使う。入力ごとに仕様を書き換えなくてよい。

集合の要素には数だけでなく[列](sequences.md)なども書ける。範囲を表す `1..3` も集合なので、`x \in 1..3` とも書ける。

`\in` は [with](pluscal-with.md) でも使う。`variables` の `\in` は最初の値を選び、`with` の `\in` は処理の途中で値を選ぶ。

## 根拠

[if_syntax.tla](../specs/pluscal/if_syntax.tla) では、`n \in -1..1` と書いた。検査すると、TLC は `3 distinct states generated` と、最初の状態が3つあることを報告した。変換後の `Init` は、`n` の行が `n \in -1..1` になった。

[duplicates_two_inputs.tla](../specs/pluscal/duplicates_two_inputs.tla) では、同じ値が2回出るかを調べる列を2通りにした。検査すると、異なる状態は12だった。列が1つの [duplicates.tla](../specs/pluscal/duplicates.tla) の6つの、ちょうど2倍である。`seq` の値は最後まで変わらないので、2つの列から始まる状態は互いに重ならない。終わった状態は次の2つだった。

| `seq` | `seen` | `is_unique` |
| --- | --- | --- |
| `<<1, 2, 3, 2>>` | `{1, 2, 3}` | `FALSE` |
| `<<1, 2, 3, 4>>` | `{1, 2, 3, 4}` | `TRUE` |

この検査では、`is_unique` が正しいかを TLC に確かめさせていない。`.cfg` に条件を書いていないためである。上の値は、TLC に状態を出力させて読んだ。

教材では [Testing More Inputs](https://learntla.com/core/pluscal.html#testing-more-inputs) がこの書き方を説明している。

## 疑問

- 最初の状態が違っても、途中で変数の値が同じになれば、異なる状態の数はどうなるか。[thousand_starts.tla](../specs/pluscal/thousand_starts.tla) で試す。
- `is_unique` が正しいことを、TLC にどう確かめさせるか。教材の次の章 [Writing an Invariant](https://learntla.com/core/invariants.html) で扱う。

## 理解の変遷

まだない。
