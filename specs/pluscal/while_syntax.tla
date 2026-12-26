---- MODULE while_syntax ----
\* while の書き方の例。1から4までを足す
EXTENDS Integers

(* --algorithm while_syntax
variables i = 1; sum = 0; finished = FALSE;

define
  Expected == pc = "Done" => (sum = 10 /\ finished)
end define;

begin
  \* while の直前にはラベルが要る
  Sum:
    while i <= 4 do
      sum := sum + i;
      i := i + 1;
    end while;
    \* 条件が成り立たなくなると、ここへ進む
    finished := TRUE;
end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "163eb590" /\ chksum(tla) = "a6731225")
VARIABLES pc, i, sum, finished

(* define statement *)
Expected == pc = "Done" => (sum = 10 /\ finished)


vars == << pc, i, sum, finished >>

Init == (* Global variables *)
        /\ i = 1
        /\ sum = 0
        /\ finished = FALSE
        /\ pc = "Sum"

Sum == /\ pc = "Sum"
       /\ IF i <= 4
             THEN /\ sum' = sum + i
                  /\ i' = i + 1
                  /\ pc' = "Sum"
                  /\ UNCHANGED finished
             ELSE /\ finished' = TRUE
                  /\ pc' = "Done"
                  /\ UNCHANGED << i, sum >>

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == Sum
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
