---- MODULE if_label_after ----
\* if の直後にラベルを足して、変換できるようにした例
\* 比べる仕様: if_label.tla

(* --algorithm if_label_after
\* 両方の枝を調べるために、flag の最初の値を2通りにする
variables flag \in {TRUE, FALSE}; x = 0;
begin
  A:
    if flag then
      B:
        skip;
    else
      skip;
    end if;
  C:
    x := 1;
end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "15011887" /\ chksum(tla) = "2be79859")
VARIABLES pc, flag, x

vars == << pc, flag, x >>

Init == (* Global variables *)
        /\ flag \in {TRUE, FALSE}
        /\ x = 0
        /\ pc = "A"

A == /\ pc = "A"
     /\ IF flag
           THEN /\ pc' = "B"
           ELSE /\ TRUE
                /\ pc' = "C"
     /\ UNCHANGED << flag, x >>

B == /\ pc = "B"
     /\ TRUE
     /\ pc' = "C"
     /\ UNCHANGED << flag, x >>

C == /\ pc = "C"
     /\ x' = 1
     /\ pc' = "Done"
     /\ flag' = flag

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == A \/ B \/ C
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
