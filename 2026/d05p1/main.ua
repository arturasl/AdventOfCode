E ← ⍣(
  ⍩(×⋕)°$"[*_]"
| ⍩(⌊÷ ⋕)°$"[/_]"
| ⍩(⋕⊂@0⇌/$"__"°⋕⊥₈) °"[oct]"
| ⍩(⋕⊂@0⍜⇌↘₁°⋕) °"[bksp]"
| ⍩(⋕⍜▽ (♭↯⧻)⌕ ⊃(∘|⊸∘°⋕⋅⋅∘|⋅∘)) °$"[_->_]"
| ⍩(⋕ ˜⊂ ⊙°⋕) °$"[_]"
)

┌─╴test
  ˙⍤ =9 E "[9]" 0
  ˙⍤ =19 E "[9]" 1
  # 
  ˙⍤ =18 E "[*9]" 2
  # 
  ˙⍤ =3 E "[/9]" 27
  ˙⍤ =1 E "[/9]" 10
  # 
  ˙⍤ =173 E "[oct]" 123
  ˙⍤ =0 E "[oct]" 0
  # 
  ˙⍤ =1 E "[bksp]" 12
  ˙⍤ =0 E "[bksp]" 1
  ˙⍤ =0 E "[bksp]" 0
  # 
  ˙⍤ =133 E "[2->3]" 123
└─╴

1
┌─╴test
  0
└─╴
⨬(0
| I ← °/$"_ _"▽¬⊸∊ @\n &rs∞0
  O ← ≡(E°□)I
  [[0 0]] map [] []
  ⍢(⊃(⊢|⋅⋅∘|⊣|⋅∘)°⊂
    ◡has
    # has num memo depth stack
    ⊃(⋅⋅⋅∘|∘|⋅∘|⋅⋅∘|⋅⋅⋅∘)
    # depth has num memo depth stack
    ↥>3
    # nok num memo depth stack
    ⨬(⟜O
      # num next_nums memo depth stack
      ⊃(⋅∘|+1◌◌◌|⋅⋅⋅⋅∘|∘|1|⋅⋅∘)
      # next_nums depth+1 stack num 1 memo
      ⊓(⊂≡⊂|insert)
    | ⋅⊃(⋅⋅∘|∘))
  | ≠0⧻)
  ⊙◌°map◌
  ?
  /+
)

# 12468 too low
