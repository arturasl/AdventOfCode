~ "r.ua" ~ R W

R.Read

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
