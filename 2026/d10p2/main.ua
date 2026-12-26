&rl□0
⊸≡(¬≍""°□)
⊜(□≡°□)
Ms ←

# Posses M ? Char M
Extract ← ⍆⟜⍜⊡(˜↯@.⧻)⊸(⊚=)

# Posses ? Pos M
Around ← (
  ⊃(≡+ [[0 1] [0 ¯1] [1 0] [¯1 0]] ¤|⋅∘|∘) # Candidates M Pos ? Pos M
  ≠@.⤚⊡                                    # BadPosses Candidates ? Candidates M
  ⍜▽◌
)

# ArrPosses ? Posses M
Next ← (
  ⊙¤
  ≡Around
  ≡⍉⍉
  ≡⍆
)

# Start Ends M
Solve ← (
  ⊃(∘|Extract @S⋅∘)Extract @@  # Starts Ends M ? M
  path(
    Next⊙⋅∘
  | ≍
    # | /+/+⌵-
  )
  -1⧻⊢
)

≡(&pSolve°□) Ms
# /×≡(Solve°□) Ms
