# tlaplus-sandbox

PlusCal を中心に、TLA+ の仕様を動かしながら学ぶためのリポジトリです。仕様を `specs/` に、そこから得た理解を `wiki/` に書きます。

## セットアップ

[mise](https://mise.jdx.dev/) が必要です。リポジトリのルートで次を実行します。

```sh
mise trust
mise install
mise run setup
```

`mise install` は Java を入れます。`mise run setup` は、PlusCal の変換器とモデル検査器 TLC を含む `tla2tools.jar` を `.tools/` に入れます。どちらも版を `mise.toml` で固定しています。

## 仕様を動かす

```sh
mise run check specs/concurrency/lost_update.tla
```

PlusCal で書いた仕様は TLA+ に変換してから検査し、変換した TLA+ を同じ `.tla` ファイルに書き込みます。検査する性質は同じ名前の `.cfg` ファイルに書きます。

| 仕様 | 内容 | 検査の結果 |
| --- | --- | --- |
| [concurrency/atomic_update](specs/concurrency/atomic_update.tla) | `lost_update` の読む処理と書く処理を1つのラベルにまとめた例 | エラーなし。5状態 |
| [concurrency/lost_update](specs/concurrency/lost_update.tla) | 2つのプロセスが同じ変数を読んでから書く PlusCal の例 | 更新が失われる反例が出る |
| [hello-world/HelloWorld](specs/hello-world/HelloWorld.tla) | `hello, world` を表示する最小の PlusCal の例（[出典](https://hazm.at/mox/lang/tla+/index.html)） | エラーなし |
| [invariants/always_unique](specs/invariants/always_unique.tla) | 「`is_unique` はいつも `TRUE`」という、成り立たない条件を検査する例（[出典](https://learntla.com/core/invariants.html#invariants)を改変） | `<<1, 1, 1, 1>>` の反例が出る |
| [invariants/correct_every_state](specs/invariants/correct_every_state.tla) | `is_unique` が正しいことを、すべての状態で検査しようとした例（[出典](https://learntla.com/core/invariants.html#testing-duplicates)を改変） | 最初の状態で破れる反例が出る |
| [invariants/correct_when_done](specs/invariants/correct_when_done.tla) | `is_unique` が正しいことを、処理が終わった状態だけで検査する例（[出典](https://learntla.com/core/invariants.html#testing-duplicates)を改変） | エラーなし。60,000状態 |
| [invariants/type_invariant](specs/invariants/type_invariant.tla) | 変数がとりうる値の範囲を検査する例（[出典](https://learntla.com/core/invariants.html#invariants)を改変） | エラーなし。60,000状態 |
| [operators/product_syntax](specs/operators/product_syntax.tla) | 直積 `\X` の書き方の例 | エラーなし |
| [operators/scratch](specs/operators/scratch.tla) | 式の値を画面に出す練習用ファイル | `3723` を表示して終わる |
| [operators/sequence_syntax](specs/operators/sequence_syntax.tla) | 列の書き方と演算子の例 | エラーなし |
| [operators/set_syntax](specs/operators/set_syntax.tla) | 集合の書き方と演算子の例 | エラーなし |
| [operators/without_integers](specs/operators/without_integers.tla) | `EXTENDS Integers` を書かずに `+` を使った PlusCal の例 | `+` の定義がないというエラーで、検査の前に止まる |
| [pluscal/auto_labels](specs/pluscal/auto_labels.tla) | `double_update` のラベルを省いた例 | 変換器がラベルを2つ足す。エラーなし。3状態 |
| [pluscal/double_update](specs/pluscal/double_update.tla) | 1つのラベルの中で同じ変数を2回更新した PlusCal の例 | ラベルが足りないというエラーで、変換できない |
| [pluscal/duplicates](specs/pluscal/duplicates.tla) | 列に同じ値が2回出るかを調べる例（[出典](https://learntla.com/core/pluscal.html#a-duplication-checker)） | エラーなし。6状態 |
| [pluscal/duplicates_all_inputs](specs/pluscal/duplicates_all_inputs.tla) | `duplicates` の調べる列を、1から10までの値を4つ並べた列すべてにした例（[出典](https://learntla.com/core/pluscal.html#starting-states)） | エラーなし。60,000状態 |
| [pluscal/duplicates_two_inputs](specs/pluscal/duplicates_two_inputs.tla) | `duplicates` の調べる列を2通りにした例（[出典](https://learntla.com/core/pluscal.html#testing-more-inputs)） | エラーなし。12状態 |
| [pluscal/if_label](specs/pluscal/if_label.tla) | `if` の枝の中にラベルがあり、`if` の直後にラベルがない例 | ラベルが足りないというエラーで、変換できない |
| [pluscal/if_label_after](specs/pluscal/if_label_after.tla) | `if_label` の `if` の直後にラベルを足した例 | エラーなし。7状態 |
| [pluscal/if_syntax](specs/pluscal/if_syntax.tla) | `if`、`elsif`、`else` と、式の `IF` の書き方の例 | エラーなし。6状態 |
| [pluscal/one_label](specs/pluscal/one_label.tla) | 3つの文を1つのラベルに置いた PlusCal の例 | エラーなし。2状態 |
| [pluscal/split_update](specs/pluscal/split_update.tla) | `double_update` の2回の更新を2つのラベルに分けた例 | エラーなし。3状態 |
| [pluscal/swap](specs/pluscal/swap.tla) | `with` を使わずに2つの変数の値を入れ替えようとした例 | 入れ替わらない反例が出る |
| [pluscal/swap_with](specs/pluscal/swap_with.tla) | `swap` を `with` で書き直した例（[出典](https://learntla.com/core/pluscal.html#with)を改変） | エラーなし。2状態 |
| [pluscal/thousand_starts](specs/pluscal/thousand_starts.tla) | 最初の状態が1000個ある例（[出典](https://learntla.com/core/pluscal.html#testing-more-inputs)） | エラーなし。1002状態 |
| [pluscal/two_labels](specs/pluscal/two_labels.tla) | `one_label` の最後の文の前にラベルを足した例 | エラーなし。3状態 |
| [pluscal/while_states](specs/pluscal/while_states.tla) | `while` を3周したときの状態の数を数える例 | エラーなし。5状態 |
| [pluscal/while_syntax](specs/pluscal/while_syntax.tla) | `while` で1から4までを足す例 | エラーなし |
| [pluscal/with_syntax](specs/pluscal/with_syntax.tla) | `with` で値に名前を付ける書き方と、集合の要素を選ぶ書き方の例 | エラーなし。5状態 |
| [tla/hour_clock](specs/tla/hour_clock.tla) | PlusCal を使わずに書いた時計 | エラーなし |

## 理解を wiki に残す

`wiki/` は [LLM Wiki](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) の考え方で運用します。教材を読んだり仕様を動かしたりして分かったことをエージェントに話すと、エージェントが関係するページを更新します。理解が変わったときは本文を書き直し、前の理解を「理解の変遷」に残します。

読み始めるページは [wiki/index.md](wiki/index.md) です。エージェントが従う規則は [CLAUDE.md](CLAUDE.md) にあります。

## 教材と出典

教材は Hillel Wayne の [Learn TLA+](https://learntla.com/) です。`specs/` のディレクトリ名はこの教材のページ名に合わせています。

`specs/operators/scratch.tla` の `ToSeconds` と `Earlier` は、教材の [Operators and Values](https://learntla.com/core/operators.html) から写しました。教材のライセンスは [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) です。
