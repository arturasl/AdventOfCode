°⊟₃&rl□0
°$"Seed: _"
Seed ←
⧻ Seed
SeedLen ←
⋕°$"Password start: _"
+100000000000000
PStart ←
⋕°$"Password length: _"
PLen ←

N ← memo(
  +1 -SeedLen
  -1 ⌈ ÷ 2 +1 √ +1 ×8
)

S ← ⊃(
  ⊂ ⊃(-1|-1×2)
| ⊂⟜++SeedLen÷2×⊃(∘|-1)⊸∘
)

R ← (
  N +PStart PLen
  ⍢(⊃(⊃(×⊃(≥⊢|<⊣)◌|⊙∘)S|-1|⋅∘)
    ⨬(◌◌
    | ⊢⊙⊣
      -1+
      ⊃(⋅∘|-⊃(⋅⋅∘|∘))
      ⊸N◌
    )
  | ≥SeedLen◌)
  ◌
  ˜⊡ Seed
)

≡R+-1PStart⇡PLen
