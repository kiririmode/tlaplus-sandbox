---- MODULE with_syntax ----
\* with の書き方の例。= は値に名前を付け、\in は集合の要素を1つ選ぶ
\* 比べる仕様: swap_with.tla
EXTENDS Integers

(* --algorithm with_syntax
variables x = 1; y = 0; z = 0;

define
  Expected == pc = "Done" => (y = 12 /\ z \in 1..3)
end define;

begin
  A:
    \* 名前はカンマで並べる。後の名前の値には、前の名前を使える
    with a = x + 1, b = a + 10 do
      y := b;
    end with;
  B:
    \* 要素を選ぶすべての場合を、TLC が調べる
    with n \in 1..3 do
      z := n;
    end with;
end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "71c6b8b5" /\ chksum(tla) = "e6026111")
VARIABLES pc, x, y, z

(* define statement *)
Expected == pc = "Done" => (y = 12 /\ z \in 1..3)


vars == << pc, x, y, z >>

Init == (* Global variables *)
        /\ x = 1
        /\ y = 0
        /\ z = 0
        /\ pc = "A"

A == /\ pc = "A"
     /\ LET a == x + 1 IN
          LET b == a + 10 IN
            y' = b
     /\ pc' = "B"
     /\ UNCHANGED << x, z >>

B == /\ pc = "B"
     /\ \E n \in 1..3:
          z' = n
     /\ pc' = "Done"
     /\ UNCHANGED << x, y >>

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == A \/ B
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
