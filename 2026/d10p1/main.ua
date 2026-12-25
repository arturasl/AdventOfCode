&rl□0
⊸≡(¬≍""°□)
⊜(□≡°□)
Ms ←

# Posses M ? Char M
Extract ← ⍆⟜⍜⊡(˜↯@.⧻)⊸(⊚=)

# Posses ? Pos InvalidPosses M
Around ← (
  ≡+ [[0 1] [0 ¯1] [1 0] [¯1 0]] ¤ # Candidates ? Pos
  ▽¬⤚˜∊⊙(⊂[[¯1¯1]])                # Candidates ? Candidates InvalidPosses
  ▽=@.⤚⊡                           # Candidates ? Candidates M
)

# ArrPosses ? Posses M
Next ← (
  ≡(□ Around)⊃(∘|¤|⋅¤|∘) # Candidates Posses ? Posses M
  ≡(□≡(⍜⊡◌⊃(⋅⋅∘|⋅∘|∘))⊃(°□|⋅¤|⋅⋅¤))⊙⊃(¤|⇡⧻)
  /◇⊂
  ≡⍆
)

Solve ← (
  ⊃(∘|Extract @S⋅∘)Extract @@  # Starts Ends M ? M
  path(
    Next⊙⋅∘ # Next ? Cur Ends M
  | ≍
  | /+/+⌵-
  )
  ⊢
  -1⧻
)

≡(&p Solve°□) Ms
# Solve°□⊢ Ms
