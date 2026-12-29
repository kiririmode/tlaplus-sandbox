---- MODULE sequence_syntax ----
\* 列の書き方の例。ASSUME の式が1つでも成り立たなければ、TLC がエラーを出す
EXTENDS Integers, Sequences

letters == <<"a", "b", "c">>

ASSUME letters[1] = "a"
ASSUME Len(letters) = 3
ASSUME Len(<<>>) = 0
ASSUME Append(letters, "d") = <<"a", "b", "c", "d">>
ASSUME <<"a">> \o <<"b", "c">> = letters
ASSUME Head(letters) = "a"
ASSUME Tail(letters) = <<"b", "c">>

\* 順番が違えば別の列になる。同じ値が2回入ってもよい
ASSUME <<1, 2>> /= <<2, 1>>
ASSUME Len(<<1, 1>>) = 2
====
