---- MODULE scratch ----
\* ToSeconds と Earlier の出典: https://learntla.com/core/operators.html (Hillel Wayne, CC BY 4.0)
EXTENDS Integers, Sequences, TLC

ToSeconds(time) == time[1]*3600 + time[2]*60 + time[3]
Earlier(t1, t2) == ToSeconds(t1) < ToSeconds(t2)

\* ここの式を書き換えて、値を試す
Eval == ToSeconds(<<1, 2, 3>>)

\* Eval の値を画面に出す
ASSUME PrintT(Eval)
====
