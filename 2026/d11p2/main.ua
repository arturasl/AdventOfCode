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
  Cal   ← ⨬(⋅∘|∘) ⊃(Cmd.IsInBetween|Cmd.Calc′|⋅∘)
└─╴

&rlCmd.Parse 0
M ←

∧Cmd.Cal M 2026
