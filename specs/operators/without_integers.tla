---- MODULE without_integers ----
\* わざとエラーを出す仕様: EXTENDS Integers を書かずに + を使うと、検査が始まる前に止まる例

(* --algorithm without_integers
variables x = 0;
begin
  Add:
    x := x + 1;
end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "79fe735b" /\ chksum(tla) = "3a96c480")
VARIABLES pc, x

vars == << pc, x >>

Init == (* Global variables *)
        /\ x = 0
        /\ pc = "Add"

Add == /\ pc = "Add"
       /\ x' = x + 1
       /\ pc' = "Done"

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == Add
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
