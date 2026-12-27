SS ← ⊃(⋅∘|∘)

~Inp {Letter Recursive Grid}

# Read input.
&rl□0
⊜(□≡°□)∘⊸≡(¬≍""°□)
⧈₃⌟∘
≡(
  ⊃(°□⊡₀
    ⊢ ⊸(˙⍤=1⧻)
    °$"Room \"_\":"
    ⊢ ⊸(˙⍤=1⧻)
  | °□⊡₁
  | °□⊡₂
  )
  Inp
)
map⊸(≡Inp.Letter)
I ←

# Read dimensions of the grid.
△ Inp.Grid get @T I
⊢
Dim ←

# Ensure all elements are of the same dimensions.
◌°map I
≡(˙⍤=1⧻◴⊂⊃(△Inp.Recursive|△ Inp.Grid))
