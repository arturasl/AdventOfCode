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

# Visisted ? Pos M Visisted
Visit′ ← (
  ⊃(¤|⋅∘|insert ⊃(∘|0|⋅⋅∘))                       # Stack M VisistedWPos ? Pos M Visisted
  ⍢(°⊂                                            # Pos Stack ? Stack
    ⊃(▽¬⤚has Around⊙⋅⊙∘|+1get ⊙⋅⋅∘|⋅⊙⊙∘)          # Candidates NDist Stack M Visisted ? Pos Stack M Visisted
    ⊃(⊙⋅⊙∘|∧(insert ⊃(°□|⋅°□)°⊟)≡□₂⊃(∘|↯⧻|⋅⋅⋅⋅∘)) # Candidates Stack M NVisisted ? Candidates Dist Stack M Visisted
    ⇌⊂⊙⇌
  | ≠0⧻
  )
  ◌◌
)

# Visisted ? Posses M
Visit ← (
  ⊙⊙(map [¯1_¯1] [¯1]) # Posses M Visisted ? Posses M
  ⍢(°⊂                 # Pos Posses ? Posses
    ⊃(⋅⊙∘|Visit′ ⊙⋅⊙∘) # Posses M NVisisted ? Pos Posses M Visisted
  | ≠0⧻
  )
  ⋅⋅∘
  remove ¯1_¯1
)

DistanceMap ← (
  ⊃(∘|Extract @S⋅∘)Extract @@  # Starts Ends M ? M
  Visit⋅⊙∘                     # Visisted ? Starts Ends M
)

# ArrPosses ? Posses M
Next ← (
  ⊙¤
  ≡Around
  ≡⍉⍉
  ≡⍆
)

# Dist ? M
Solve ← (
  ⟜(¤□DistanceMap)
  ⊃(∘|Extract @S⋅∘)Extract @@  # Starts Ends M ? M
  path(
    Next⊙⋅∘
  | ≍
  | /↥≡(get ⊙°□)⊙⋅⋅∘
  )
  -1⧻⊢
)

/×≡(Solve°□) Ms
