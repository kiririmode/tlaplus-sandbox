---- MODULE thousand_starts ----
\* 最初の状態が1000個ある仕様で、異なる状態の数を数える例
\* 出典: https://learntla.com/core/pluscal.html#testing-more-inputs (Hillel Wayne, CC BY 4.0)。モジュールの行を足した
EXTENDS Integers

(* --algorithm thousand_starts
variables x \in 1..1000;
begin
  A:
    x := 0;
  B:
    x := x + 1;
end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "4970635f" /\ chksum(tla) = "3af041d4")
VARIABLES pc, x

vars == << pc, x >>

Init == (* Global variables *)
        /\ x \in 1..1000
        /\ pc = "A"

A == /\ pc = "A"
     /\ x' = 0
     /\ pc' = "B"

B == /\ pc = "B"
     /\ x' = x + 1
     /\ pc' = "Done"

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == A \/ B
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
