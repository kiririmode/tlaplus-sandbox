---- MODULE if_label ----
\* わざとエラーを出す仕様: if の枝の中にラベルがあるのに、if の直後にラベルがない例
\* 比べる仕様: if_label_after.tla

(* --algorithm if_label
variables flag = TRUE; x = 0;
begin
  A:
    if flag then
      B:
        skip;
    else
      skip;
    end if;
    x := 1;
end algorithm; *)
====
