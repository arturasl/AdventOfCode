~R {
  N
  C ← [∞ ∞]
  L ← □"$"
  R ← □"$"
}
RNew ← ⍜R.R◌ ⍜R.L◌ ⍜R.C◌ R

S ← ⊃(⋅∘|∘)

IsResolved ← ×× ≍□"$"R.R S≍□"$"⊸R.L S≠∞⊢⊸R.C
AResolved  ← ˙⍤ IsResolved
AResolved RNew□"A" [1 2] □"$" □"$"

IsOffset ← ×× S≍□"$"R.R S¬≍□"$"⊸R.L S≠∞⊢⊸R.C
AOffset  ← ˙⍤ IsOffset
AOffset RNew□"A" [1 2] □"A" □"$"

&rl⍣(
  ⍩(⍜R.C◌⊙(⊂∩⋕)R□)°$"_ is at _,_"
| ⍩(⍜R.L◌⍜R.C◌⊙(⊂∩⋕)R□)°$"_ is _,_ from _"
| ⍩(⍜R.R◌⍜R.L◌R□)°$"_ is between _ and _"
) 0
▽⧆₁⊸≡R.N
map ⊸≡R.N

G ← (
  # value stack mp
  ⍣( #
    AResolved
    ⍩(⊙∘)
  | #
    ⊸AOffset
    ⍩(
      ⊃(⊸IsResolved get ⊙⋅∘ R.L|⊙⊙∘)
      ⨬( #
        ⊂⊂∩R.N
      | R.C
        ⍜R.C+S
        ⍜R.L(□"$"◌)
        ⊙S
        ⊸R.N
        insert
        S
      )
    )
  | #
    ⍩(
      ◡(×◡∩IsResolved ⊃(get R.L⊙⋅∘|get R.R⊙⋅∘))
      ⨬( #
        ⊂⊂₃∩₃R.N
      | ÷2+∩R.C
        ˜⍜R.C◌
        ⍜R.L(□"$"◌)
        ⍜R.R(□"$"◌)
        ⊙S
        ⊸R.N
        insert
        S
      )
    )
  )
)
◌⍢(G⊙S⊸get⊙S°⊂|≠0⧻) [□"SHOVEL"]
R.C get □"SHOVEL"
