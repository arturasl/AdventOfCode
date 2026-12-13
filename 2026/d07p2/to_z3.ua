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
└─╴

&rl⍣(
  ⍩(R.New ⊓(□|⊂∩⋕|□"$"|□"$"))°$"_ is at _,_"
| ⍩(R.New ⊓(□|⊂∩⋕|□|□"$"))°$"_ is _,_ from _"
| ⍩(R.New W[∞ ∞]□)°$"_ is between _ and _"
) 0

⊸(▽¬⊸∊[□"$"]◴♭≡(⊂₃⊃(R.N|R.F|R.S)))
≡(
  ∩&p⊃($"(declare-const _-y Int)"|$"(declare-const _-x Int)")
)

≡(
  ⍣( #
    ⊸R.AResolved
    ⍩(
      ⊃(R.N|°⊟ R.C)
      ⟜(&p $"(assert (= _-y _))")
      &p $"(assert (= _-x _))"
    )
  | #
    ⊸R.AOffset
    ⍩(
      ⊸(⊙W⊃(R.N|⊢ R.C|R.F))
      &p $"(assert (= _-y (+ _-y _)))"
      ⊙W⊃(R.N|⊣ R.C|R.F)
      &p $"(assert (= _-x (+ _-x _)))"
    )
  | #
    ⍩(
      ⊃(R.N|R.F|R.S)
      ⊃(&p $"(assert (= _-y (/ (+ _-y _-y) 2)))"
      | &p $"(assert (= _-x (/ (+ _-x _-x) 2)))")
    )
  )
)

&p "(check-sat)"
&p "(get-value (SHOVEL-y SHOVEL-x))"
