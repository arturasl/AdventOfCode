&rl∘0
M ←

°⊟△M
H ←
W ←

"|-F7LJ"
A ←

♭₂⊞⊂∩(-1⇡) 3 3
MS  ←
NS′ ← ≡+ MS ¤
NS  ← ↯3_3 ⬚@#⊡ NS′

▽⊸≡(↥∩(=0)°⊟)MS
MC  ←
NC′ ← ≡+ MC ¤

SS ← ⊃(⋅∘|∘)

CostMultiplier ← ⊞(+1+⊙(×1000)) ⇡H ⇡W
CToPrintTime   ← ⬚0˜⊡ 2_3_5_7_11_13 ⊗A
MToCost        ← /+/+ × CostMultiplier ≡(≡CToPrintTime)

S′ ← ⨬(⋅∘|⊙◌) SS ⊸⊙∊
St ← ⍜⊡(S′ @| "|F7") 0_1 ⍜⊡(S′ @- "#-LJ") 0_1
Sl ← ⍜⊡(S′ @- "-FL") 1_0 ⍜⊡(S′ @| "#|7J") 1_0
Sr ← ⍜⊡(S′ @- "-7J") 1_2 ⍜⊡(S′ @| "#|FL") 1_2
Sb ← ⍜⊡(S′ @| "|LJ") 2_1 ⍜⊡(S′ @- "#-F7") 2_1
Sc ← ⍜(⊡[2_2 2_0 0_2 0_0])("####"◌)
S  ← Sc Sb Sr Sl St

R′ ← ⍣(
  ˙⍤⊸≠@. ⊡1_1
| ⍩@F ˙⍤ ↥ ∩(≍"-|") ⊃(⊡[0_1 1_0]|⊡[1_2 2_1])
| ⍩@7 ˙⍤ ↥ ∩(≍"-|") ⊃(⊡[0_1 1_2]|⊡[1_0 2_1])
| ⍩@J ˙⍤ ↥ ∩(≍"|-") ⊃(⊡[1_2 2_1]|⊡[0_1 1_0])
| ⍩@L ˙⍤ ↥ ∩(≍"|-") ⊃(⊡[1_0 2_1]|⊡[0_1 1_2])
| ⍩@- ˙⍤ ↥ ∩(≍"--") ⊃(⊡[0_1 2_1]|⊡[1_0 1_2])
| ⍩@| ˙⍤ ↥ ∩(≍"||") ⊃(⊡[1_0 1_2]|⊡[0_1 2_1])
| ⍩⊡1_1
)

R ← (
  ⊸△                        # Dims M ? M
  ♭₂⊞⊂ ∩⇡ °⊟                # InitStack ? Dims
  ⍢(                        # ? Stack M
    °⊂                      # Pos Stack ? Stack
    ◡(NS⊙⋅∘)                # Around Pos Stack M ? Pos Stack M
    R′ S                    # ResolvedChar ? Around
    ◡(⬚@#⊡⋅⊙⋅∘)             # PrevChar ResolvedChar Pos Stack M ? ResolvedChar Pos Stack M
    ⊸=                      # Same ResolvedChar ? PrevChar ResolvedChar
    ⨬(                      # ? ResolvedChar Pos Stack M
      ◡(⍜⊡(∘◌)⊃(⋅∘|⋅⋅⋅∘|∘)) # NewM ResolvedChar Pos Stack M ? ResolvedChar Pos Stack M
      ⊃(⋅⋅⊙⊙◌|∘)            # Pos Stack NewM ? NewM ResolvedChar Pos Stack M
      ⊂NC′                  # NewStack ? Pos Stack
    | ◌◌
    )
  | ≠0⧻)
  ◌
)

MToCost R M
