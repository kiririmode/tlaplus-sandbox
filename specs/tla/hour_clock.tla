---- MODULE hour_clock ----
\* PlusCal を使わず、TLA+ で直接書いた例。1時から12時を繰り返す時計
EXTENDS Integers

VARIABLE hour

Init == hour \in 1..12
Next == hour' = IF hour = 12 THEN 1 ELSE hour + 1
Spec == Init /\ [][Next]_hour

HourInRange == hour \in 1..12
====
