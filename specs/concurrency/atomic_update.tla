---- MODULE atomic_update ----
\* 「読んでから書く」を1つのラベルにまとめると、更新が失われない例
\* 比べる仕様: lost_update.tla
EXTENDS Integers

(* --algorithm atomic_update
variables x = 0;

define
  \* 全員が終わったら、x は足した回数の 2 になっているはず
  AllCounted == (\A p \in 1..2: pc[p] = "Done") => x = 2
end define;

process worker \in 1..2
variables tmp = 0;
begin
  \* 読む処理と書く処理が、同じ1ステップに入る
  Update:
    tmp := x;
    x := tmp + 1;
end process;

end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "ff36b20f" /\ chksum(tla) = "76e1b21")
VARIABLES pc, x

(* define statement *)
AllCounted == (\A p \in 1..2: pc[p] = "Done") => x = 2

VARIABLE tmp

vars == << pc, x, tmp >>

ProcSet == (1..2)

Init == (* Global variables *)
        /\ x = 0
        (* Process worker *)
        /\ tmp = [self \in 1..2 |-> 0]
        /\ pc = [self \in ProcSet |-> "Update"]

Update(self) == /\ pc[self] = "Update"
                /\ tmp' = [tmp EXCEPT ![self] = x]
                /\ x' = tmp'[self] + 1
                /\ pc' = [pc EXCEPT ![self] = "Done"]

worker(self) == Update(self)

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == /\ \A self \in ProcSet: pc[self] = "Done"
               /\ UNCHANGED vars

Next == (\E self \in 1..2: worker(self))
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(\A self \in ProcSet: pc[self] = "Done")

\* END TRANSLATION 
====
