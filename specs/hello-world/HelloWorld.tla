---- MODULE HelloWorld ----
\* "hello, world" を1回表示して終わる、最小の PlusCal の例
\* 出典: https://hazm.at/mox/lang/tla+/index.html (TAKAMI Torao)
\*
\* 全体の流れ:
\*   1. 下の algorithm のブロックに、動かしたい手順を PlusCal で書く
\*   2. 変換器が手順を TLA+ に直し、その下の TRANSLATION のブロックに書く
\*   3. TLC が、変換後の Spec を検査する（Spec を使うことは HelloWorld.cfg で指定する）

\* print を使うために、標準モジュール TLC を読み込む
EXTENDS TLC

\* PlusCal は TLA+ から見るとコメントなので、コメントの記号で囲んで書く
(* --algorithm HelloWorld
begin
  \* Greeting はラベル。ラベルから次のラベル（ここでは終わり）までが1ステップになる。
  \* 変換後は、今どのラベルにいるかを変数 pc が持ち、"Greeting" から "Done" に変わる
  Greeting:
    print "hello, world";
end algorithm; *)

\* ここから下は変換器が書く。変換のたびに書き直されるので、手で直さない
\* BEGIN TRANSLATION (chksum(pcal) = "8124a86e" /\ chksum(tla) = "56880286")
VARIABLE pc

vars == << pc >>

Init == /\ pc = "Greeting"

Greeting == /\ pc = "Greeting"
            /\ PrintT("hello, world")
            /\ pc' = "Done"

(* Allow infinite stuttering to prevent deadlock on termination. *)
Terminating == pc = "Done" /\ UNCHANGED vars

Next == Greeting
           \/ Terminating

Spec == Init /\ [][Next]_vars

Termination == <>(pc = "Done")

\* END TRANSLATION 
====
