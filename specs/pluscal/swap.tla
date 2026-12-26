---- MODULE swap ----
\* わざと反例を出す仕様: with を使わずに x と y を入れ替えようとして、失敗する例
\* 比べる仕様: swap_with.tla
EXTENDS Integers

(* --algorithm swap
variables x = 1; y = 2;

define
  Swapped == pc = "Done" => (x = 2 /\ y = 1)
end define;

begin
  A:
    y := x;
    x := y;
end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "57efa03" /\ chksum(tla) = "6c7db09c")
VARIABLES pc, x, y

(* define statement *)
Swapped == pc = "Done" => (x = 2 /\ y = 1)


vars == << pc, x, y >>

Init == (* Global variables *)
        /\ x = 1
        /\ y = 2
        /\ pc = "A"

A == /\ pc = "A"
     /\ y' = x
     /\ x' = y'
     /\ pc' = "Done"

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == A
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
