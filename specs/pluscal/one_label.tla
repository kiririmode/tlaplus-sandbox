---- MODULE one_label ----
\* 3つの文を1つのラベルに置くと、全体が1ステップになる例
\* 比べる仕様: two_labels.tla
EXTENDS Integers, TLC

(* --algorithm one_label
variables x = 0;
begin
  First:
    x := x + 1;
    print x;
    print "second";
end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "ace54d4" /\ chksum(tla) = "3549c0eb")
VARIABLES pc, x

vars == << pc, x >>

Init == (* Global variables *)
        /\ x = 0
        /\ pc = "First"

First == /\ pc = "First"
         /\ x' = x + 1
         /\ PrintT(x')
         /\ PrintT("second")
         /\ pc' = "Done"

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == First
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
