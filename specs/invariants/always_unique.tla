---- MODULE always_unique ----
\* わざと反例を出す例。「is_unique はいつも TRUE」という、成り立たない不変条件を検査する
\* 出典: https://learntla.com/core/invariants.html#invariants (Hillel Wayne, CC BY 4.0)。改変した
EXTENDS Integers, Sequences, TLC

S == 1..10

(* --algorithm always_unique
variables
  seq \in S \X S \X S \X S;  \* 調べる列
  index = 1;             \* いま見ている位置
  seen = {};             \* これまでに見た値
  is_unique = TRUE;      \* 重複がなければ TRUE のまま

define
  AlwaysUnique == is_unique = TRUE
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
\* BEGIN TRANSLATION (chksum(pcal) = "17949f65" /\ chksum(tla) = "eefb0260")
VARIABLES pc, seq, index, seen, is_unique

(* define statement *)
AlwaysUnique == is_unique = TRUE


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
