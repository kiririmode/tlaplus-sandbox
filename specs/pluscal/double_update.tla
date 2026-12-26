---- MODULE double_update ----
\* わざとエラーを出す仕様: 1つのラベルの中で同じ変数を2回更新すると、変換できない例
\* 比べる仕様: split_update.tla
EXTENDS Integers

(* --algorithm double_update
variables x = 0;
begin
  A:
    x := x + 1;
    x := x + 1;
end algorithm; *)
====
