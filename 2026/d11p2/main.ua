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
⍢(⊃(⋅∘|¤⊡⊃(-1|M)|∘)                       # Sols FixedCmd Lvl ? Lvl CurSol
  ≡(⊃(Cmd.RCalcCur|Cmd.RCalcPrev)⊃(⋅∘|∘)) # NextSols1 NextSols2 ? Sols FixedCmd
  ◴▽⊸(≠∞)⊂                                # NextSols ? NextSols1 NextSols2
  ⊃(-1⋅∘|∘)                               # NextLvl NextSols ? NextSols Lvl
  ⊃(⊙∘|&p$"_: _"⊃(+1|⋅⧻))
| ≠0
)
⧻◌
