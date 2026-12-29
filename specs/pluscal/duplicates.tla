---- MODULE duplicates ----
\* 列に同じ値が2回出るかを調べる例
\* 出典: https://learntla.com/core/pluscal.html#a-duplication-checker (Hillel Wayne, CC BY 4.0)。コメントを足した
EXTENDS Integers, Sequences, TLC

(* --algorithm duplicates
variables
  seq = <<1, 2, 3, 2>>;  \* 調べる列
  index = 1;             \* いま見ている位置
  seen = {};             \* これまでに見た値
  is_unique = TRUE;      \* 重複がなければ TRUE のまま

begin
  Iterate:
    while index <= Len(seq) do
      if seq[index] \notin seen then
        seen := seen \union {seq[index]};
      else
        is_unique := FALSE;
      end if;
      index := index + 1;
    end while;
end algorithm; *)
\* BEGIN TRANSLATION (chksum(pcal) = "b4f80dae" /\ chksum(tla) = "f0e2a9b0")
VARIABLES pc, seq, index, seen, is_unique

vars == << pc, seq, index, seen, is_unique >>

Init == (* Global variables *)
        /\ seq = <<1, 2, 3, 2>>
        /\ index = 1
        /\ seen = {}
        /\ is_unique = TRUE
        /\ pc = "Iterate"

Iterate == /\ pc = "Iterate"
           /\ IF index <= Len(seq)
                 THEN /\ IF seq[index] \notin seen
                            THEN /\ seen' = (seen \union {seq[index]})
                                 /\ UNCHANGED is_unique
                            ELSE /\ is_unique' = FALSE
                                 /\ seen' = seen
                      /\ index' = index + 1
                      /\ pc' = "Iterate"
                 ELSE /\ pc' = "Done"
                      /\ UNCHANGED << index, seen, is_unique >>
           /\ seq' = seq

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == Iterate
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
