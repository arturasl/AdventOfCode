~ "util.ua" ~ Dim I Inp SS

PrintGrid ← ≡(&p≡(⨬(@█|@ )=@.))

# Grid ? WhichToPick Rec
Expand′! ← (
  ≡(≡(^0 get ⊙I)) # RecMatrix ? Rec
  /⊂≡(/≡⊂)
)

# Grid ? Lvl
Expand ← (
  ⊙(Inp.Recursive get @T I)
  ⍥(Expand′!Inp.Recursive)
  Expand′!Inp.Grid
)

# Posses ? Pos Grid
Around ← (
  + [0_1 0_¯1 1_0 ¯1_0] ¤
  ⤚⬚@#⊡
  ▽=@.
)

# Posses ? Grid
InitPosses ← ≡(˜⊂0)▽=@.⊃(≡⊢|⇡⧻)

# MinDist ? Lvl
Solve ← (
  Expand                   # Grid ? Lvl
  ⊃(¯1_¯1|⧻⊢|InitPosses|∘) # Start Dim InitPosses Grid ? Grid
  path(
    # Pos Dim InitPosses Grid
    ⊸(≍¯1_¯1)
    ⨬(Around⊙⋅⋅∘
    | ∘◌◌
    )
  | =+1⊣
  )
  -2⧻⊢
)

# Solve 0 # 40
# Solve 1 # 222
# Solve 2 # 1_168
# Solve 3 # 6_006
# Solve 4 # 30_520
