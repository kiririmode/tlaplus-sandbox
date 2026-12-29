---
status: 確認済み
updated: 2026-12-29
---

# 標準モジュールの読み込み

## 今の理解

`EXTENDS Integers` は、標準モジュール `Integers` の定義を自分の仕様に取り込む宣言である。標準モジュールは、よく使う定義をまとめたファイルである。取り込んだ定義は、自分の仕様に書いた定義と同じように使える。

`+` や `..` のような整数の記号は、読み込まないと使えない。`Integers` を読み込むと、次の記号が使える。

| 種類 | 記号 |
| --- | --- |
| 計算 | `+`、`-`、`*`、`^`（べき乗）、`\div`（整数の割り算）、`%`（余り） |
| 比較 | `<`、`>`、`<=`、`>=` |
| 範囲 | `a..b`（`a` から `b` までの整数の集合） |
| 集合 | `Nat`（0以上の整数の全体）、`Int`（整数の全体） |

`=` と `\in`、`1` のような数字は、何も読み込まなくても使える。

`EXTENDS` は1つの仕様に1行しか書けない。複数のモジュールを読み込むときは、`EXTENDS Integers, TLC` のようにカンマで並べる。`TLC` は、`print` を使うために読み込む [TLC モジュール](tlc-module.md)である。[列](sequences.md)の長さなどを調べるには `Sequences` を、[集合](sets.md)の要素を数えるには `FiniteSets` を読み込む。

`EXTENDS` は、クラスの継承とは違う。変数に型を付ける働きはなく、`Integers` を読み込んでも変数は整数型にならない。

## 根拠

- [without_integers.tla](../specs/operators/without_integers.tla) には、`EXTENDS Integers` を書かずに `x := x + 1` と書いた。検査すると、状態を調べ始める前に `Could not find declaration or definition of symbol '+'.` というエラーで止まった。
- 教材の [Operators and Values](https://learntla.com/core/operators.html) は、足し算と `a..b` に `EXTENDS Integers` が要ることと、`EXTENDS` を1行しか書けないことを説明している。同じページに、TLA+ は型のない言語だとある。
- 教材の [Modules](https://learntla.com/core/modules.html#extends) は、`EXTENDS` に書いたモジュールの中身が、自分のファイルと同じ名前空間に入ると説明している。
- `tla2tools.jar` に入っている `Integers.tla` は `Int` と負の数の `-` を定義し、表の残りの記号を `Naturals` モジュールから取り込んでいる。

## 疑問

まだない。

## 理解の変遷

まだない。
