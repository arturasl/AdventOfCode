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

# Grid ? WhichToPick Rec Map
Expand! ← (
  ≡(≡(^0 get ⊙°□))⊙[□] # RecMatrix ? Rec Map
  /⊂≡(/≡⊂)
)
Expand!Inp.Recursive (Inp.Recursive get @T I) I
Expand!Inp.Recursive SS I
Expand!Inp.Recursive SS I
Expand!Inp.Grid SS I
