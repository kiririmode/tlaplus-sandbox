---
status: 確認済み
updated: 2026-12-29
---

# PlusCal の with

## 今の理解

`with` は、[ラベル](labels.md)の中で使う一時的な名前を作る。

```text
with a = x + 1, b = a + 10 do
  y := b;
end with;
```

`x` が1なら、`a` は2、`b` は12になり、`y` は12に更新される。

- `with` のあとに `名前 = 値` を書き、`do` と `end with;` の間に文を書く。
- 名前が複数あるときは、カンマで並べる。後の名前の値には、前の名前を使える。
- 名前と値は `=` で結ぶ。`:=` は、すでにある変数を更新するときに使う。

作った名前は変数ではない。状態には含まれず、次の制限がある。

| 書き方 | 結果 |
| --- | --- |
| `with a = x do a := 2; end with;` | 名前には代入できない。変換器が `Assignment to undeclared variable a` というエラーを出す |
| `with a = x do y := a; end with; x := a;` | `end with;` のあとでは名前を使えない。検査の前に ``Unknown operator: `a'.`` というエラーが出る |
| `with a = x do L: y := a; end with;` | 中にラベルを書けない。変換器が ``Label in `with' statement`` というエラーを出す |

`with` の中の更新も、外側のラベルの更新として数える。`with` の中で更新した変数を、同じラベルの中でもう一度更新すると、[ラベルの規則](label-rules.md)に反する。

`with` は、更新する前の値を残しておきたいときに役立つ。2つの変数の値を入れ替える例を、[更新の順番](update-order.md)に書いた。

### 集合から1つ選ぶ with

`=` の代わりに `\in` を書くと、集合の要素を1つ選ぶ。

```text
with n \in 1..3 do
  z := n;
end with;
```

どの要素を選ぶかは決まっていない。TLC は、1、2、3 を選ぶ場合をすべて調べる。`variables` でも `\in` を使える。その働きは、[最初の状態を複数にする](initial-states.md)に書いた。

## 根拠

[with_syntax.tla](../specs/pluscal/with_syntax.tla) では、`x = 1` から始めて、上の2つの書き方を順に動かした。検査するとエラーはなく、`y` は12になった。`z` が1、2、3になる3つの最後の状態が見つかった。

変換後の TLA+ では、`=` の `with` は `LET a == x + 1 IN` に、`\in` の `with` は `\E n \in 1..3:` になった。

制限の表のエラーは、それぞれの書き方をラベル `A` の中に置いた仕様を検査して確かめた。

教材では [with](https://learntla.com/core/pluscal.html#with) が基本の書き方とラベルの制限を、[Nondeterminism](https://learntla.com/core/nondeterminism.html) が `\in` の書き方を説明している。

## 疑問

まだない。

## 理解の変遷

まだない。
