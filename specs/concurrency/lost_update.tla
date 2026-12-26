---- MODULE lost_update ----
\* 2つのプロセスが「読んでから書く」と、片方の更新が失われる例
EXTENDS Integers

(* --algorithm lost_update
variables x = 0;

define
  \* 全員が終わったら、x は足した回数の 2 になっているはず
  AllCounted == (\A p \in 1..2: pc[p] = "Done") => x = 2
end define;

process worker \in 1..2
variables tmp = 0;
begin
  \* ラベルからラベルまでが、割り込まれない1ステップになる
  Read:
    tmp := x;
  Write:
    x := tmp + 1;
end process;

end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "26e0d41c" /\ chksum(tla) = "403aaf34")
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
        /\ pc = [self \in ProcSet |-> "Read"]

Read(self) == /\ pc[self] = "Read"
              /\ tmp' = [tmp EXCEPT ![self] = x]
              /\ pc' = [pc EXCEPT ![self] = "Write"]
              /\ x' = x

Write(self) == /\ pc[self] = "Write"
               /\ x' = tmp[self] + 1
               /\ pc' = [pc EXCEPT ![self] = "Done"]
               /\ tmp' = tmp

worker(self) == Read(self) \/ Write(self)

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == /\ \A self \in ProcSet: pc[self] = "Done"
               /\ UNCHANGED vars

Next == (\E self \in 1..2: worker(self))
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(\A self \in ProcSet: pc[self] = "Done")

\* END TRANSLATION 
====
