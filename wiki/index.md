# wiki の一覧

## PlusCal

- [PlusCal の記法の読み方](pluscal-notation.md): `lost_update` を例に、`process`、`:=`、`\A`、`=>` と、変換後に出る記法の意味をまとめる。（未確認）
- [ラベルと割り込み](labels.md): ラベルから次のラベルまでが1ステップになり、その切れ目に別のプロセスが割り込む。ラベルの中は atomic である。（確認済み）

## TLA+

- [状態とステップ](steps.md): ステップは状態から次の状態への1回の移り変わりで、PlusCal ではラベルが区切りを決める。（未確認）
- [TLC の統計の読み方](state-counts.md): Diameter、Found、Distinct、Queue は、ありうる状態をどこまで調べたかを示す。Queue が0なら調べ残しがない。（未確認）
- [標準モジュールの読み込み](extends.md): `EXTENDS` は、モジュールの定義を自分の仕様に取り込む宣言である。`+` や `..` は `Integers` を読み込むと使える。（未確認）
- [TLC モジュール](tlc-module.md): `print` などを使うために読み込む標準モジュールである。モデル検査器の TLC とは別のものである。（未確認）
