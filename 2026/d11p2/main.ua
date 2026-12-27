SS           ← ⊃(⋅∘|∘)
IntIntersect ← ⊂⊃(↥∩⊢|↧∩⊣)
IntUnion     ← ⊂⊃(↧∩⊢|↥∩⊣)
IntIsOk      ← >⊃(⊢|⊣)
IntArrNegSnd ← ≡[⊃(⊢|×¯1⊣)]
IntArrClean ← (
  ▽⊸(≡IntIsOk)              # IntArrWoEmpty ? IntArr
  IntArrNegSnd⍆IntArrNegSnd # IntArrSortedFstNegSnd ? IntArr
  ⊃(∘|[¯∞_¯∞])
  ∧(
    ⊙°⊂                                 # CurInt PrevInt IntArrWoPrev ? CurInt IntArr
    ◡(IntIsOk IntIntersect ⊙[⊃(⊢|+1⊣)]) # ShouldMerge CurInt PrevInt ? CurInt PrevInt
    ⨬(⊂₃                                # IntArrWBoth ? CurInt PrevInt IntArr
    | ⊂IntUnion                         # IntArrWMerged ? CurInt PrevInt IntArr
    )
  )
  ⇌
  ↘₁
)
IntArrLen ← /+≡(-⊃(⊢|⊣))

┌─╴Cmd
  ~ {Mul Val Lo Hi}

  Parse ← Cmd⍣(
    ⍩(⊃(1|⋕|⨬(⊃(∘|∞)|¯∞)⋅⊃(⊢=@<|⋅⋕))) °$"acc = acc + _ if acc _ _"
  | ⍩(⊃(¯1|⋕|⨬(⊃(∘|∞)|¯∞)⋅⊃(⊢=@<|⋅⋕)))°$"acc = _ - acc if acc _ _"
  | ⍩(⊃(1|⋕|¯∞∞))°$"acc = acc + _"
  | ⍩(⊃(¯1|⋕|¯∞∞)) °$"acc = _ - acc"
  )

  # Int ? Cmd
  AsInt ← [⊃(+1Cmd.Lo|Cmd.Hi)]
  AsInvInt ← (
    ⊸(+⊃(=¯∞Cmd.Lo|×2=∞Cmd.Hi))
    ⨬(˙⍤0|[⊃(Cmd.Hi|∞)]|[¯∞ +1Cmd.Lo]|[0 0])
  )

  # Acc ? Cmd Acc
  RCalc′ ← (
    ×⊃(-Cmd.Val|Cmd.Mul|Cmd.Mul)
    SS
    =¯1
    ⨬(∘|[⊃(+1⊣|+1⊢)])
  )
  RCalcCur  ← IntIntersect Cmd.AsInt ⟜Cmd.RCalc′
  RCalcPrev ← IntIntersect Cmd.AsInvInt
└─╴

&rlCmd.Parse 0
M ←
L ← ⧻M

L [2026_2027]
⍢(⊃(⋅∘|¤⊡⊃(-1|M)|∘)                  # Sols FixedCmd Lvl ? Lvl CurSol
  ≡(⊃(Cmd.RCalcCur|Cmd.RCalcPrev)SS) # NextSols1 NextSols2 ? Sols FixedCmd
  IntArrClean ⊂                      # NextSols ? NextSols1 NextSols2
  ⊃(-1⋅∘|∘)                          # NextLvl NextSols ? NextSols Lvl
  ⊃(⊙∘|&p$"_: len = _"⊃(+1|⋅IntArrLen))
| ≠0
)
IntArrLen◌
