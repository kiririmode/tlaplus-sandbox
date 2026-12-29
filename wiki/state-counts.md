---
status: 確認済み
updated: 2026-12-29
---

# TLC の統計の読み方

## 今の理解

モデル検査器の TLC は、検査の間、ありうる[状態](steps.md)をどこまで調べたかを数で示す。

| 欄 | 意味 |
| --- | --- |
| Time | 検査を始めてからの時間 |
| Diameter | 最初の状態から最も深い状態までに並ぶ、状態の個数 |
| Found | 見つけた状態の延べ数。同じ状態に再び着いた分も数える |
| Distinct | 重複を除いた、異なる状態の数 |
| Queue | 見つけたが、その先をまだ調べていない状態の数 |

検査が終わって Queue が0なら、ありうる状態をすべて調べ終えている。反例が見つかると検査は途中で止まるので、Queue に状態が残ることがある。

これらの数からは、性質が守られたかどうかは分からない。それは、`No error has been found` かエラーの表示で確かめる。

Found が Distinct より多いのは異常ではない。すでに見つけた状態に別のステップで着くと、Found だけが増える。PlusCal の仕様では、変換器が足す `Terminating` がその例になる。`Terminating` は、処理が終わったあとの、変数を何も変えないステップである。このステップがあるので、正常な終了はデッドロック（次に進めるステップがない状態）と判定されない。

## 根拠

[two_labels.tla](../specs/pluscal/two_labels.tla) を検査すると、Diameter が3、Found が4、Distinct が3、Queue が0になった。状態は次のようにつながる。

```text
① x = 0, pc = "First"     最初の状態
     ↓ First
② x = 1, pc = "Second"
     ↓ Second
③ x = 1, pc = "Done"      ⟲ Terminating で③から③へ移る
```

異なる状態は①、②、③の3つである。①から③まで状態が3つ並ぶので、Diameter も3になる。Found の4は、この3つに、③から③へ移って着いた1回を足した数である。

ほかの仕様の結果も並べる。

| 仕様 | Found | Distinct | Queue | 結果 |
| --- | --- | --- | --- | --- |
| [one_label.tla](../specs/pluscal/one_label.tla) | 3 | 2 | 0 | エラーなし |
| [two_labels.tla](../specs/pluscal/two_labels.tla) | 4 | 3 | 0 | エラーなし |
| [lost_update.tla](../specs/concurrency/lost_update.tla) | 13 | 12 | 3 | 反例が出て途中で止まった |

[thousand_starts.tla](../specs/pluscal/thousand_starts.tla) では、Found が2002、Distinct が1002になった。1000個の[最初の状態](initial-states.md)が、次のステップでどれも同じ状態に着くからである。Found は、最初の1000、同じ状態に着いた1000回、`B` の1回、`Terminating` の1回を足した数である。

コマンドで実行したときは、同じ数が `4 states generated, 3 distinct states found, 0 states left on queue.` と `The depth of the complete state graph search is 3.` の形で出る。

教材では [Setup](https://learntla.com/core/setup.html) と [Writing Specifications](https://learntla.com/core/pluscal.html) が、これらの欄を説明している。

## 疑問

まだない。

## 理解の変遷

まだない。
