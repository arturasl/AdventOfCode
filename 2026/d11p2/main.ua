┌─╴Cmd
  ~ {Mul Val Lo Hi}

  Parse ← Cmd⍣(
    ⍩(⊃(1|⋕|⨬(⊃(∘|∞)|¯∞)⋅⊃(⊢=@<|⋅⋕))) °$"acc = acc + _ if acc _ _"
  | ⍩(⊃(¯1|⋕|⨬(⊃(∘|∞)|¯∞)⋅⊃(⊢=@<|⋅⋕)))°$"acc = _ - acc if acc _ _"
  | ⍩(⊃(1|⋕|¯∞∞))°$"acc = acc + _"
  | ⍩(⊃(¯1|⋕|¯∞∞)) °$"acc = _ - acc"
  )

  # Ok ? Cmd Num
  IsInBetween ← ↧⊃(>Cmd.Lo|<Cmd.Hi)

  # Acc ? Cmd Acc
  Calc′ ← +⊙×⊃(Cmd.Val|Cmd.Mul)
  Calc  ← ⨬(⋅∘|∘) ⊃(Cmd.IsInBetween|Cmd.Calc′|⋅∘)

  # Acc ? Cmd Acc
  RCalc′    ← ×⊃(-Cmd.Val|Cmd.Mul)
  RCalcCur  ← ⨬(∞|∘)⊸Cmd.IsInBetween ⟜Cmd.RCalc′
  RCalcPrev ← ⨬(∞|∘)¬⊸Cmd.IsInBetween
└─╴

&rlCmd.Parse 0
M ←
L ← ⧻M

L [2026]
⍢(⊃(⋅∘|∘)                                              # Sols Lvl ? Lvl CurSol
  ◡(≡(⊃(Cmd.RCalcCur|Cmd.RCalcPrev)⊃(˜⊡ M◌|∘)) ⊙(¤-1)) # NextSols1 NextSols2 Sols Lvl ? Sols Lvl
  ◴▽⊸(≠∞)⊂                                             # NextSols ? NextSols1 NextSols2
  ⊃(-1⋅⋅∘|∘)                                           # NextLvl NextSols ? NextSols CurSols Lvl
  ⊃(⊙∘|&p$"_: _"⊃(+1|⋅⧻))
| ≠0
)
⧻◌
