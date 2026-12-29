---
status: 確認済み
updated: 2026-12-29
---

# 不変条件

## 今の理解

不変条件は、見つかったすべての[状態](steps.md)で成り立つべき条件である。TLC は、最初の状態も途中の状態も終わった状態も、1つずつ確かめる。成り立たない状態が1つでもあれば、エラーになる。

不変条件を書かなければ、TLC は処理の結果が正しいかを確かめない。その検査が「エラーなし」で終わっても、結果が正しいとは言えない。

### 書き方

2つのファイルに書く。

1. `.tla` の `variables` と `begin` の間に `define` を置き、条件に名前を付ける。`define` の中では、PlusCal の変数を使える。
2. `.cfg` に `INVARIANT` と条件の名前を書く。`.tla` に書いただけでは、検査されない。

```text
define
  TypeInvariant ==
    /\ is_unique \in BOOLEAN
    /\ seen \subseteq S
    /\ index \in 1..Len(seq) + 1
end define;
```

`/\` は「かつ」の意味で、条件を縦に並べるときは先頭の行にも付けられる。`BOOLEAN` は、`TRUE` と `FALSE` の[集合](sets.md)である。

TLA+ の変数には型がない。その代わりに、この例のように、変数がとりうる値の範囲を不変条件に書いて確かめる。

### 終わった状態だけで確かめる

処理の答えのように、終わるまで正しくならないものは、`=>`（ならば）を使って、確かめる状態を絞る。

```text
IsCorrect == pc = "Done" => is_unique = IsUnique(seq)
```

`pc` は、次に実行するラベルを持つ変数である。途中の状態では `pc = "Done"` が成り立たないので、右側が何であっても条件は真になる。終わった状態でだけ、右側が確かめられる。

不変条件に書けるのは、1つの状態だけを見て真か偽かが決まる式である。`x'`（ステップの後の `x` の値）を含む式は書けない。変換器が作る `Terminating` は、終わったあとの何も変えないステップを表す式で、`UNCHANGED vars` を通じて後の値を含む。したがって、`Terminating => IsCorrect` は不変条件にできない。

### 反例の読み方

不変条件が成り立たない状態が見つかると、TLC は検査を止め、最初の状態からその状態までの列を反例として出す。最後に並ぶのが、条件が成り立たない状態である。

TLC は、最初の状態から近い順に状態を調べる。したがって、反例は、違反に着くまでのステップが最も少ないものになる。同じ長さの反例がほかにあっても、TLC が出すのは1つだけである。

## 根拠

[type_invariant.tla](../specs/invariants/type_invariant.tla) では、重複を調べる仕様に上の `TypeInvariant` を足した。検査するとエラーはなく、異なる状態は60,000だった。

[always_unique.tla](../specs/invariants/always_unique.tla) では、`AlwaysUnique == is_unique = TRUE` という成り立たない条件を検査した。反例の `seq` は `<<1, 1, 1, 1>>` で、次の3つの状態が並んだ。

| 状態 | `index` | `seen` | `is_unique` | `pc` |
| --- | --- | --- | --- | --- |
| 1 | 1 | `{}` | `TRUE` | `"Iterate"` |
| 2 | 2 | `{1}` | `TRUE` | `"Iterate"` |
| 3 | 3 | `{1}` | `FALSE` | `"Iterate"` |

2番目の値を見た時点で違反になるので、列の残りは見ていない。異なる状態は、全部で60,000あるうちの20,001まで調べたところで止まった。

[correct_every_state.tla](../specs/invariants/correct_every_state.tla) では、`is_unique` が正しいことを、次の条件で検査した。

```text
IsUnique(s) == Cardinality(seen) = Len(s)
IsCorrect == is_unique = IsUnique(seq)
```

検査すると、`Invariant IsCorrect is violated by the initial state` というエラーが出た。最初の状態では、`is_unique` は `TRUE` である。一方、`seen` は空で要素の数は0、列の長さは4なので、`IsUnique(seq)` は `FALSE` である。処理の結果が正しくても、処理が終わる前の状態で条件が破れる。

[correct_when_done.tla](../specs/invariants/correct_when_done.tla) では、`IsCorrect` に `pc = "Done" =>` を付けた。検査するとエラーはなく、異なる状態は60,000だった。この条件が誤りを見つけられることは、`is_unique` の最初の値を `FALSE` に変えた仕様で確かめた。列 `<<1, 2, 3, 4>>` の終わった状態で、条件が破れた。

`Terminating => IsCorrect` も、別の仕様で試した。`define` の中に書くと、``Unknown operator: `Terminating'.`` というエラーが出た。`Terminating` は、`define` より後ろに書き込まれるからである。変換結果の後ろに書くと、`is not a state predicate (one with no primes or temporal operators)` というエラーが出た。

教材では、[Testing Duplicates](https://learntla.com/core/invariants.html#testing-duplicates) が `pc` と `=>` を使う書き方を説明している。

調べる順番は、TLC の出力の `Running breadth-first search Model-Checking` で確かめた。breadth-first search（幅優先探索）は、近い状態から順に調べる方法である。この出力は、並列に動かす数が1つ（`1 worker`）のときのものである。

教材では [Invariants](https://learntla.com/core/invariants.html#invariants) が不変条件と反例の読み方を説明している。

## 疑問

- `IsUnique(s)` は、列 `s` だけでなく変数 `seen` にも頼っている。`s` だけを見て重複を判定するには、どう書くか。教材の次の節 [Quantifiers](https://learntla.com/core/invariants.html#quantifiers) で扱う。

## 理解の変遷

- 2026-12-29: `IsCorrect` をすべての状態で検査しても、エラーなしで終わると予想した。`correct_every_state` を検査すると、最初の状態で破れた。
- 2026-12-29: `Terminating => IsCorrect` と書けば直ると考えた。終わったときだけ確かめるという考えは合っていたが、`Terminating` はステップを表す式なので、不変条件には使えなかった。
