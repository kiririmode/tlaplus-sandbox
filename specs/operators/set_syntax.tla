---- MODULE set_syntax ----
\* 集合の書き方の例。ASSUME の式が1つでも成り立たなければ、TLC がエラーを出す
EXTENDS Integers, FiniteSets

ASSUME 2 \in {1, 2}
ASSUME 3 \notin {1, 2}
ASSUME {1, 2} \union {5} = {1, 2, 5}
ASSUME {1, 2} \intersect {2, 5} = {2}
ASSUME {1, 2} \ {2} = {1}
ASSUME {1, 2} \subseteq {1, 2, 5}
ASSUME Cardinality({1, 2, 5}) = 3

\* 順番と重複は区別しない
ASSUME {1, 2} = {2, 1}
ASSUME {1, 1} = {1}

ASSUME 1..3 = {1, 2, 3}

\* 空集合の要素の数は0
ASSUME Cardinality({}) = 0
====
