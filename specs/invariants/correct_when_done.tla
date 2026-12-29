---- MODULE correct_when_done ----
\* is_unique が正しいことを、処理が終わった状態だけで検査する例
\* 出典: https://learntla.com/core/invariants.html#testing-duplicates (Hillel Wayne, CC BY 4.0)。改変した
EXTENDS Integers, Sequences, FiniteSets, TLC

S == 1..10

(* --algorithm correct_when_done
variables
  seq \in S \X S \X S \X S;  \* 調べる列
  index = 1;             \* いま見ている位置
  seen = {};             \* これまでに見た値
  is_unique = TRUE;      \* 重複がなければ TRUE のまま

define
  IsUnique(s) == Cardinality(seen) = Len(s)
  IsCorrect == pc = "Done" => is_unique = IsUnique(seq)
end define;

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
\* BEGIN TRANSLATION (chksum(pcal) = "26de57c0" /\ chksum(tla) = "de6482d9")
VARIABLES pc, seq, index, seen, is_unique

(* define statement *)
IsUnique(s) == Cardinality(seen) = Len(s)
IsCorrect == pc = "Done" => is_unique = IsUnique(seq)


vars == << pc, seq, index, seen, is_unique >>

Init == (* Global variables *)
        /\ seq \in S \X S \X S \X S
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
