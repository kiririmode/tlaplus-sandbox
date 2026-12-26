---- MODULE if_syntax ----
\* if、elsif、else の書き方の例。枝の中にラベルがないので、全体が1ステップになる
\* 比べる仕様: if_label.tla
EXTENDS Integers

(* --algorithm if_syntax
\* すべての枝を調べるために、n の最初の値を3通りにする
variables n \in -1..1; sign = "none"; is_zero = FALSE; abs = 0;

define
  AbsIsNotNegative == pc = "Done" => abs >= 0
end define;

begin
  A:
    if n > 0 then
      sign := "positive";
    elsif n < 0 then
      sign := "negative";
    else
      sign := "zero";
    end if;
    \* else は省ける。条件が成り立たなければ、何もせずに次の文へ進む
    if n = 0 then
      is_zero := TRUE;
    end if;
    \* 値を選ぶだけなら、式の IF を使える。こちらの ELSE は省けない
    abs := IF n < 0 THEN 0 - n ELSE n;
end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "6950f6f3" /\ chksum(tla) = "e2a1dba9")
VARIABLES pc, n, sign, is_zero, abs

(* define statement *)
AbsIsNotNegative == pc = "Done" => abs >= 0


vars == << pc, n, sign, is_zero, abs >>

Init == (* Global variables *)
        /\ n \in -1..1
        /\ sign = "none"
        /\ is_zero = FALSE
        /\ abs = 0
        /\ pc = "A"

A == /\ pc = "A"
     /\ IF n > 0
           THEN /\ sign' = "positive"
           ELSE /\ IF n < 0
                      THEN /\ sign' = "negative"
                      ELSE /\ sign' = "zero"
     /\ IF n = 0
           THEN /\ is_zero' = TRUE
           ELSE /\ TRUE
                /\ UNCHANGED is_zero
     /\ abs' = (IF n < 0 THEN 0 - n ELSE n)
     /\ pc' = "Done"
     /\ n' = n

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == A
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
