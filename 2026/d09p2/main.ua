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

Simpl′ ← ⨬(⋅∘|⊙◌) SS ⊸⊙∊
SimplT ← ⍜⊡(Simpl′ @| "|F7") 0_1 ⍜⊡(Simpl′ @- "#-LJ") 0_1
SimplL ← ⍜⊡(Simpl′ @- "-FL") 1_0 ⍜⊡(Simpl′ @| "#|7J") 1_0
SimplR ← ⍜⊡(Simpl′ @- "-7J") 1_2 ⍜⊡(Simpl′ @| "#|FL") 1_2
SimplB ← ⍜⊡(Simpl′ @| "|LJ") 2_1 ⍜⊡(Simpl′ @- "#-F7") 2_1
SimplC ← ⍜(⊡[2_2 2_0 0_2 0_0])("####"◌)
Simpl  ← SimplC SimplB SimplR SimplL SimplT

ResolveChar ← ⍣(
  ˙⍤⊸≠@. ⊡1_1
| ⍩@F ˙⍤ ↥ ∩(≍"-|") ⊃(⊡[0_1 1_0]|⊡[1_2 2_1])
| ⍩@7 ˙⍤ ↥ ∩(≍"-|") ⊃(⊡[0_1 1_2]|⊡[1_0 2_1])
| ⍩@J ˙⍤ ↥ ∩(≍"|-") ⊃(⊡[1_2 2_1]|⊡[0_1 1_0])
| ⍩@L ˙⍤ ↥ ∩(≍"|-") ⊃(⊡[1_0 2_1]|⊡[0_1 1_2])
| ⍩@- ˙⍤ ↥ ∩(≍"--") ⊃(⊡[0_1 2_1]|⊡[1_0 1_2])
| ⍩@| ˙⍤ ↥ ∩(≍"||") ⊃(⊡[1_0 1_2]|⊡[0_1 2_1])
| ⍩⊡1_1
) Simpl

ResolveM ← (
  ⊸△                        # Dims M ? M
  ♭₂⊞⊂ ∩⇡ °⊟                # InitStack ? Dims
  ⍢(                        # ? Stack M
    °⊂                      # Pos Stack ? Stack
    ◡(NS⊙⋅∘)                # Around Pos Stack M ? Pos Stack M
    ResolveChar             # ResolvedChar ? Around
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

PointPoses ← ˜▽ ♭₂⊞⊂∩⇡ H W ♭⌕@.

ClusterAtPos ← (
  ⊃(¤|map [¯1_¯1] [1])
  # ? Stack NVisisted GVisited M
  ⍢(°⊂                                       # Pos Stack ? Stack
    ◡(↥⊃(has⊃(∘|⋅⋅⋅∘)|≠@.⬚@#⊡⊙⋅⋅⋅∘))         # IsValid Pos Stack NVisisted GVisisted Map ? Pos Stack NVisited GVisisted Map
    ⨬(⊃(⊙∘|insert ⊙⊃(1|⋅∘)|insert ⊙⊃(1|⋅⋅∘)) # Pos Stack NVisisted GVisited ? Pos Stack NVisisted GVisited
      ⊂ NC′
    | ◌
    )
  | ≠0⧻
  )
  ◌
  remove ¯1_¯1
  °map
  ⊙⋅⊙◌
)
# ClusterAtPos 0_0 map [¯1_¯1] [1] M

Clusters ← (
  ⊃(PointPoses|[]|map [¯1_¯1] [1]|∘)
  # ? Candidates Result Vissited M
  ⍢(°⊂                         # Pos Candidates ? Candidates
    ⊃(ClusterAtPos⊙⋅⋅⊙∘|⋅⊙⊙⋅∘) # Cluster Visisted Candidates Result M ? Pos Candidates Result Visisted M
    ⊃(⋅⋅∘|⊂⊃(□|⋅⋅⋅∘)|⋅∘|⋅⋅⋅⋅∘)
  | ≠0⧻
  )
  ⋅⊙⋅◌
  ▽⊸≡(≠0⧻°□)
)

# ≡(⧻°□) Clusters ResolveM M
# ≡&p ResolveM M
