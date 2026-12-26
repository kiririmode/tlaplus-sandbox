---- MODULE swap_with ----
\* with で更新前の値に名前を付け、x と y を入れ替える例
\* 出典: https://learntla.com/core/pluscal.html#with (Hillel Wayne, CC BY 4.0) を改変
\* 比べる仕様: swap.tla
EXTENDS Integers

(* --algorithm swap_with
variables x = 1; y = 2;

define
  Swapped == pc = "Done" => (x = 2 /\ y = 1)
end define;

begin
  A:
    with tmp_x = x, tmp_y = y do
      y := tmp_x;
      x := tmp_y;
    end with;
end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "2db585a4" /\ chksum(tla) = "3e065dec")
VARIABLES pc, x, y

(* define statement *)
Swapped == pc = "Done" => (x = 2 /\ y = 1)


vars == << pc, x, y >>

Init == (* Global variables *)
        /\ x = 1
        /\ y = 2
        /\ pc = "A"

A == /\ pc = "A"
     /\ LET tmp_x == x IN
          LET tmp_y == y IN
            /\ y' = tmp_x
            /\ x' = tmp_y
     /\ pc' = "Done"

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == A
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
