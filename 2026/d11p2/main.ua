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
  RCalc′ ← ×⊃(-Cmd.Val|Cmd.Mul)
  ˙⍤=2385 RCalc′ Cmd.Parse "acc = acc + -359" 2026
  ˙⍤=1667 RCalc′ Cmd.Parse "acc = acc + 359" 2026
  ˙⍤=¯2385 RCalc′ Cmd.Parse "acc = -359 - acc" 2026
  RCalcCur  ← ⨬(∞|∘)⊸Cmd.IsInBetween ⟜Cmd.RCalc′
  RCalcPrev ← ⨬(∞|∘)¬⊸Cmd.IsInBetween
  RCalc     ← ⊃RCalcCur RCalcPrev
└─╴

&rlCmd.Parse 0
M ←
L ← ⧻M

# Lvl CurSol NextSol ? Calc Lvl CurSol
Up! ← (
  ⊃(⋅∘|∘)                   # Sols Lvl ? Lvl CurSol
  ◡(≡(^0⊃(˜⊡ M◌|∘)) ⊙(¤-1)) # NextSols Sols Lvl ? Sols Lvl
  ▽⊸(≠∞)                    # NextSolsWoInf ? NextSols
  ⊃(⋅⋅∘|⋅∘|∘)               # Lvl CurSols NextSols ? NextSols CurSols Lvl
)

L [2026]
⍢(Up!Cmd.RCalcCur
  Up!Cmd.RCalcPrev
  ⊃(-1|◴⊂⋅⋅⊙∘)
  ⊃(⊙∘|&p$"_: _"⊃(+1|⋅⧻))
| ≠0
)
⧻◌
