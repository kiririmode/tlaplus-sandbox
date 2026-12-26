---- MODULE two_labels ----
\* 最後の文の前にラベルを足すと、2ステップに分かれる例
\* 比べる仕様: one_label.tla
EXTENDS Integers, TLC

(* --algorithm two_labels
variables x = 0;
begin
  First:
    x := x + 1;
    print x;
  Second:
    print "second";
end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "facc7b46" /\ chksum(tla) = "dee2ae03")
VARIABLES pc, x

vars == << pc, x >>

Init == (* Global variables *)
        /\ x = 0
        /\ pc = "First"

First == /\ pc = "First"
         /\ x' = x + 1
         /\ PrintT(x')
         /\ pc' = "Second"

Second == /\ pc = "Second"
          /\ PrintT("second")
          /\ pc' = "Done"
          /\ x' = x

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == First \/ Second
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
