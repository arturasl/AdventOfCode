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
| ⍩(⍜R.L(□◌)⍜R.C◌⊙(⊂∩⋕)R□)°$"_ is _,_ from _"
| ⍩(⍜R.R(□◌)⍜R.L(□◌)R□)°$"_ is between _ and _"
) 0

⊸(▽¬⊸∊[□"$"]◴♭≡(⊂₃⊃(R.N|R.L|R.R)))
≡(
  ∩&p⊃($"(declare-const _-y Int)"|$"(declare-const _-x Int)")
)

≡(
  ⍣( #
    ⊸AResolved
    ⍩(
      ⊃(R.N|°⊟ R.C)
      ⟜(&p $"(assert (= _-y _))")
      &p $"(assert (= _-x _))"
    )
  | #
    ⊸AOffset
    ⍩(
      ⊸(⊙S⊃(R.N|⊢ R.C|R.L))
      &p $"(assert (= _-y (+ _-y _)))"
      ⊙S⊃(R.N|⊣ R.C|R.L)
      &p $"(assert (= _-x (+ _-x _)))"
    )
  | #
    ⍩(
      ⊃(R.N|R.L|R.R)
      ⊃(&p $"(assert (= _-y (/ (+ _-y _-y) 2)))"
      | &p $"(assert (= _-x (/ (+ _-x _-x) 2)))")
    )
  )
)

&p "(check-sat)"
&p "(get-value (SHOVEL-y SHOVEL-x))"
