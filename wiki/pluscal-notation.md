---
status: 確認済み
updated: 2026-12-29
---

# PlusCal の記法の読み方

## 今の理解

[lost_update.tla](../specs/concurrency/lost_update.tla) を例に、PlusCal の仕様に出る記法をまとめる。この仕様では、2つのプロセスが共有の変数 `x` を読み、1を足して書く。

### 全体の構造

```text
---- MODULE lost_update ----          モジュールの始まり。名前はファイル名と揃える
EXTENDS Integers                      + や .. を使えるようにする

(* --algorithm lost_update            PlusCal の始まり
variables x = 0;                      全プロセスが共有する変数と、最初の値
define ... end define;                条件などに名前を付ける場所
process worker \in 1..2               プロセスを2つ作る
variables tmp = 0;                    プロセスごとに別々に持つ変数
begin                                 処理の始まり
  Read:                               ラベル
    tmp := x;
  Write:
    x := tmp + 1;
end process;
end algorithm; *)                     PlusCal の終わり

\* BEGIN TRANSLATION ...              変換器が書く TLA+。手で直さない
\* END TRANSLATION
====                                  モジュールの終わり
```

`\*` から行末までと、`(*` から `*)` までは、TLA+ のコメントである。PlusCal はコメントの中に書き、変換器がそれを読んで TLA+ に直す。`EXTENDS` の働きは、[標準モジュールの読み込み](extends.md)に書いた。

### プロセスと処理

| 記法 | 読み方 |
| --- | --- |
| `process worker \in 1..2` | 集合 `1..2` の要素ごとに、プロセスを1つ作る。要素の1と2が、プロセスの番号になる |
| `Read:` | ラベル。次のラベルまでの処理が1[ステップ](steps.md)になる |
| `tmp := x` | `tmp` の値を `x` の値に更新する |

`=` と `:=` と `==` は、それぞれ働きが違う。

| 記法 | 働き | 例 |
| --- | --- | --- |
| `=` | 等しいかどうかを比べる。`variables` の中では最初の値を決める | `x = 2`、`variables x = 0;` |
| `:=` | 変数の値を更新する。PlusCal の処理の中だけで使う | `x := tmp + 1;` |
| `==` | 式に名前を付ける | `AllCounted == ...` |

### 検査する条件

```text
AllCounted == (\A p \in 1..2: pc[p] = "Done") => x = 2
```

この行は「全プロセスが終わっているならば、`x` は2である」と読む。

| 記法 | 読み方 |
| --- | --- |
| `\A p \in 1..2: P` | `1..2` のすべての要素 `p` について、`P` が成り立つ |
| `pc[p]` | プロセス `p` が次に実行するラベル。終わったプロセスでは `"Done"` になる |
| `A => B` | `A` ならば `B`。`A` が成り立たないときは、`B` が何であっても真になる |

`.cfg` に `INVARIANT AllCounted` と書くと、TLC は見つけたすべての状態でこの条件を確かめる。この種の条件を[不変条件](invariants.md)と呼ぶ。最初の状態は `x = 0` なので、条件が `x = 2` だけだと、そこで違反になる。`=>` の左に「全プロセスが終わっている」と書いてあるので、途中の状態は違反にならない。

`.cfg` の `SPECIFICATION Spec` は、変換後の `Spec` を検査の対象にする指定である。

### 変換後の TLA+

変換器が書いた部分には、次の記法が出る。

| 記法 | 読み方 |
| --- | --- |
| `A /\ B` | `A` かつ `B` |
| `A \/ B` | `A` または `B` |
| `\E self \in 1..2: P` | `1..2` の要素のうち、`P` が成り立つ `self` がある |
| `x'` | ステップの後の `x` の値 |
| `[self \in 1..2 \|-> 0]` | 1と2のそれぞれに、値0を対応させたもの。TLA+ では関数と呼ぶ。プロセスごとの `tmp` は、この形で1つの変数にまとまる |
| `[tmp EXCEPT ![self] = x]` | `tmp` のうち、`self` の値だけを `x` に替えたもの |
| `<< pc, x, tmp >>` | 順に並べた組 |
| `UNCHANGED vars` | `vars` の変数がどれも変わらない |
| `[][Next]_vars` | どのステップも `Next` を満たすか、`vars` の変数が1つも変わらない |

たとえば `tmp := x;` は、`tmp' = [tmp EXCEPT ![self] = x]` に変換される。

## 根拠

- 例の行と変換後の式は、[lost_update.tla](../specs/concurrency/lost_update.tla) と [lost_update.cfg](../specs/concurrency/lost_update.cfg) から写した。
- 教材の [Writing Specifications](https://learntla.com/core/pluscal.html) は、`:=` を変数の更新、`=` を比較と説明している。
- 教材の [Writing an Invariant](https://learntla.com/core/invariants.html) は、`define`、`pc`、`=>`、`\A` を説明している。
- 教材の [Concurrency](https://learntla.com/core/concurrency.html) は、プロセスが複数あると `pc` がプロセスからラベルへの関数になることと、プロセスごとの変数を説明している。
- 教材の [TLA+](https://learntla.com/core/tla.html) は、`x'`、`UNCHANGED`、`EXCEPT` を説明している。

このラベルの分け方で反例が出る理由は、[ラベルと割り込み](labels.md)に書いた。

## 疑問

まだない。

## 理解の変遷

まだない。
