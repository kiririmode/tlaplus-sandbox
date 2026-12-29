---
status: 確認済み
updated: 2026-12-29
---

# 集合

## 今の理解

集合は値の集まりである。`{` と `}` で囲んで書く。要素が1つもない集合は `{}` と書く。

集合は順番も重複も区別しない。`{1, 2}` と `{2, 1}` は等しく、`{1, 1}` と `{1}` も等しい。順番と重複を区別したいときは、[列](sequences.md)を使う。

| 書き方 | 意味 | 例 |
| --- | --- | --- |
| `x \in S` | `x` が `S` に入っている | `2 \in {1, 2}` は真 |
| `x \notin S` | `x` が `S` に入っていない | `3 \notin {1, 2}` は真 |
| `S \union T` | 少なくとも一方に入っている要素の集合 | `{1, 2} \union {5}` は `{1, 2, 5}` |
| `S \intersect T` | 両方に入っている要素の集合 | `{1, 2} \intersect {2, 5}` は `{2}` |
| `S \ T` | `S` にあって `T` にない要素の集合 | `{1, 2} \ {2}` は `{1}` |
| `S \subseteq T` | `S` の要素がすべて `T` に入っている | `{1, 2} \subseteq {1, 2, 5}` は真 |
| `Cardinality(S)` | 要素の数 | `Cardinality({1, 2, 5})` は `3` |

表の演算子のうち、[モジュールの読み込み](extends.md)が要るのは `Cardinality` だけである。`EXTENDS FiniteSets` と書く。

集合に要素を1つ足すときは、足す値を `{` と `}` で囲んで集合にしてから `\union` でつなぐ。PlusCal で変数 `S` に5を足すなら、`S := S \union {5};` と書く。

整数の範囲を表す `1..3` も集合で、`{1, 2, 3}` と等しい。`..` には `EXTENDS Integers` が要る。列の集合を作る `\X` は、[直積](cartesian-product.md)に書いた。

## 根拠

[set_syntax.tla](../specs/operators/set_syntax.tla) に、表の例と、順番と重複を区別しないことを `ASSUME` で書いた。`ASSUME` は、成り立つはずの式を書く宣言である。検査するとエラーはなかった。

教材では [Sets](https://learntla.com/core/operators.html#sets) が集合の書き方を、[Sets of Values](https://learntla.com/core/operators.html#sets-of-values) が `a..b` を説明している。

## 疑問

まだない。

## 理解の変遷

まだない。
