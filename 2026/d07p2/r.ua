W ← ⊃(⋅∘|∘)

┌─╴R
  ~ {
    N
    C ← [∞ ∞]
    F ← □"$"
    S ← □"$"
  }

  New ← ⍜R.S◌ ⍜R.F◌ ⍜R.C◌ R

  IsResolved ← ×× ≍□"$"S W≍□"$"⊸F W≠∞⊢⊸C
  AResolved  ← ˙⍤ IsResolved
  AResolved New□"A" [1 2] □"$" □"$"

  IsOffset ← ×× W≍□"$"S W¬≍□"$"⊸F W≠∞⊢⊸C
  AOffset  ← ˙⍤ IsOffset
  AOffset New□"A" [1 2] □"A" □"$"

  Read ← &rl⍣(
    ⍩(R.New ⊓(□|⊂∩⋕|□"$"|□"$"))°$"_ is at _,_"
  | ⍩(R.New ⊓(□|⊂∩⋕|□|□"$"))°$"_ is _,_ from _"
  | ⍩(R.New ⊓(□|[∞ ∞]|□|□))°$"_ is between _ and _"
  ) 0
└─╴
