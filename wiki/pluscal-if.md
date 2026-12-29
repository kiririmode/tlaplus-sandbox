---
status: 確認済み
updated: 2026-12-26
---

# PlusCal の if

## 今の理解

PlusCal の `if` は、条件によって実行する文を選ぶ。

```text
if n > 0 then
  sign := "positive";
elsif n < 0 then
  sign := "negative";
else
  sign := "zero";
end if;
```

- 条件のあとに `then` を書き、最後を `end if;` で閉じる。
- 2つ目以降の条件は `elsif` で書く。`else if` ではない。
- 条件は上から順に調べ、最初に成り立った枝だけを実行する。
- `else` は省ける。省いた場合は、どの条件も成り立たなければ、何もせずに次の文へ進む。
- 条件の中の `=` は比較である。値の更新には `:=` を使う。
- 何もしない枝には `skip;` と書く。

### ラベルとの関係

枝の中にラベルがなければ、`if` は前の文と同じラベルに属し、同じ1[ステップ](steps.md)で終わる。枝ごとに同じ変数を更新してもよい。実行する枝は1つなので、更新は1回になるからである。

枝の中にラベルがあるときは、`if` の直後の文にもラベルが要る。理由は、[ラベルの規則](label-rules.md)に書いた。

### 式の IF

TLA+ には、値を選ぶ式の `IF` もある。大文字で書き、`end if` は付けない。

```text
abs := IF n < 0 THEN 0 - n ELSE n;
```

| 比べる点 | PlusCal の `if` | TLA+ の `IF` |
| --- | --- | --- |
| 選ぶもの | 実行する文 | 値 |
| 書ける場所 | PlusCal の処理の中 | 式を書ける場所 |
| `else` | 省ける | 省けない |

式は必ず値を持つので、`IF` には `ELSE` が要る。変換器は、PlusCal の `if` を TLA+ の `IF` に直す。`else` を省いた `if` には、変換器が `ELSE` を足す。

## 根拠

[if_syntax.tla](../specs/pluscal/if_syntax.tla) では、`n` の最初の値を -1、0、1 の3通りにして、上の2つの例を動かした。検査するとエラーはなく、最後の状態は次のようになった。

| `n` | `sign` | `abs` |
| --- | --- | --- |
| -1 | `"negative"` | 1 |
| 0 | `"zero"` | 0 |
| 1 | `"positive"` | 1 |

`elsif` は、変換後に `ELSE` の中の `IF` になった。`else` を省いた `if n = 0` には、`is_zero` を変えない `ELSE` が足された。

教材では、PlusCal の `if` を [Writing Specifications の if](https://learntla.com/core/pluscal.html#if) が、式の `IF` を [Operators and Values の IF-THEN-ELSE](https://learntla.com/core/operators.html#if-then-else) が説明している。

## 疑問

まだない。

## 理解の変遷

まだない。
