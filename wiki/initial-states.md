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

最初の状態を増やしても、異なる状態が同じ割合で増えるとは限らない。違う最初の状態から始めても、途中で全変数の値が同じになれば、そこから先は1つの状態として数える。

```text
variables x \in 1..1000;
begin
  A:
    x := 0;
  B:
    x := x + 1;
```

この例では、`A` を終えると `x` は必ず0になる。1000個の最初の状態が、ここで1つの状態に合流する。

`\in` は [with](pluscal-with.md) でも使う。`variables` の `\in` は最初の値を選び、`with` の `\in` は処理の途中で値を選ぶ。

## 根拠

[if_syntax.tla](../specs/pluscal/if_syntax.tla) では、`n \in -1..1` と書いた。検査すると、TLC は `3 distinct states generated` と、最初の状態が3つあることを報告した。変換後の `Init` は、`n` の行が `n \in -1..1` になった。

[duplicates_two_inputs.tla](../specs/pluscal/duplicates_two_inputs.tla) では、同じ値が2回出るかを調べる列を2通りにした。検査すると、異なる状態は12だった。列が1つの [duplicates.tla](../specs/pluscal/duplicates.tla) の6つの、ちょうど2倍である。`seq` の値は最後まで変わらないので、2つの列から始まる状態は互いに重ならない。終わった状態は次の2つだった。

| `seq` | `seen` | `is_unique` |
| --- | --- | --- |
| `<<1, 2, 3, 2>>` | `{1, 2, 3}` | `FALSE` |
| `<<1, 2, 3, 4>>` | `{1, 2, 3, 4}` | `TRUE` |

この検査では、`is_unique` が正しいかを TLC に確かめさせていない。`.cfg` に条件を書いていないためである。上の値は、TLC に状態を出力させて読んだ。

[duplicates_all_inputs.tla](../specs/pluscal/duplicates_all_inputs.tla) では、[直積](cartesian-product.md)を使い、1から10までの値を4つ並べた列をすべて調べた。最初の状態は10,000、異なる状態は60,000だった。ここでも `seq` の値が最後まで残るので、列ごとに6つの状態ができ、合流しない。検査は約1秒で終わった。

[thousand_starts.tla](../specs/pluscal/thousand_starts.tla) では、上の `x \in 1..1000` の例を検査した。異なる状態は1002で、内訳は次のとおりだった。

| `pc` | `x` | 異なる状態の数 |
| --- | --- | --- |
| `"A"` | 1から1000 | 1000 |
| `"B"` | 0 | 1 |
| `"Done"` | 1 | 1 |

教材では [Testing More Inputs](https://learntla.com/core/pluscal.html#testing-more-inputs) がこの書き方を説明している。

## 疑問

- `is_unique` が正しいことを、TLC にどう確かめさせるか。教材の次の章 [Writing an Invariant](https://learntla.com/core/invariants.html) で扱う。

## 理解の変遷

- 2026-12-29: `thousand_starts` の異なる状態は2002だと予想した。検査すると1002だった。`A` を終えた状態は、どの最初の状態から来ても `x = 0`、`pc = "B"` の1つだった。
