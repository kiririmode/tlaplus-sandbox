---
status: 確認済み
updated: 2026-12-29
---

# 列

## 今の理解

列は値を順番に並べたものである。ほかの言語の配列やリストに当たる。`<<` と `>>` で囲んで書く。

```text
letters == <<"a", "b", "c">>
```

`letters[1]` は、最初の値の `"a"` になる。番号は0ではなく1から始まる。`letters[0]` や `letters[4]` のように、範囲の外の番号を読むとエラーになる。

`EXTENDS Sequences` と書いて `Sequences` モジュールを[読み込む](extends.md)と、次の演算子を使える。

| 書き方 | 意味 | `letters` での値 |
| --- | --- | --- |
| `Len(s)` | 長さ | `Len(letters)` は `3` |
| `Append(s, e)` | 末尾に値を1つ足した列 | `Append(letters, "d")` は `<<"a", "b", "c", "d">>` |
| `s \o t` | 2つの列をつないだ列 | `<<"a">> \o <<"b", "c">>` は `letters` と等しい |
| `Head(s)` | 最初の値 | `Head(letters)` は `"a"` |
| `Tail(s)` | 最初の値を除いた残りの列 | `Tail(letters)` は `<<"b", "c">>` |

どの演算子も新しい値を返すだけで、元の列は変わらない。変数 `s` の末尾に値を足すときは、PlusCal で `s := Append(s, e);` と書く。

列は順番を区別し、同じ値を何度でも持てる。どちらも区別しないのが[集合](sets.md)である。列を先頭から順に調べる例は、[PlusCal の while](pluscal-while.md)に書いた。

## 根拠

[sequence_syntax.tla](../specs/operators/sequence_syntax.tla) に、表の値を `ASSUME` で書いた。`ASSUME` は、成り立つはずの式を書く宣言である。式が成り立たなければ、TLC がエラーを出す。検査するとエラーはなかった。同じ仕様で、`<<1, 2>>` と `<<2, 1>>` が違うことと、`<<1, 1>>` の長さが2になることも確かめた。

`letters[0]` と `letters[4]` は、それぞれ別の仕様で値を表示させて確かめた。`letters[0]` では、`Attempted to access index 0 of tuple` に続いて `which is out of bounds.` というエラーが出た。`letters[4]` でも、番号だけが違う同じエラーが出た。

教材では [Sequences](https://learntla.com/core/operators.html#sequences) が列の書き方を説明している。

## 疑問

まだない。

## 理解の変遷

まだない。
