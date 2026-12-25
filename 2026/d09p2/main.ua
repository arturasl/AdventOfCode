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

# Letter ? Letter Expected Have
ResolveChars′ ← (
  ⨬(@$◌|∘) /× ≡(↥⊃(=|=@.◌)°⊟) ⍉⊟ ⊃(⋅∘|⋅⋅∘|∘)
)
ResolveChars ← (
  Simpl
  ⊸=@. ⊸⊡1_1
  ⨬(¤⊙◌ # If middle is not dot, preserve char.
  |     #
    ◌
    ⊡[0_1 1_0 2_1 1_2]
    ⊃(ResolveChars′ @F "-||-"
    | ResolveChars′ @7 "--||"
    | ResolveChars′ @J "|--|"
    | ResolveChars′ @L "||--"
    | ResolveChars′ @- "----"
    | ResolveChars′ @| "||||"
    )
    ⊂₆
    ▽⊸≠@$
  )
)
ResolveChar ← ⨬(⋅∘|°¤⊙◌) =1⊸⧻ ResolveChars ⟜(⊡1_1)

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
  # ? Candidates Result Visited M
  ⍢(°⊂                         # Pos Candidates ? Candidates
    ⊃(ClusterAtPos⊙⋅⋅⊙∘|⋅⊙⊙⋅∘) # Cluster Visited Candidates Result M ? Pos Candidates Result Visited M
    ⊃(⋅⋅∘|⊂⊃(□|⋅⋅⋅∘)|⋅∘|⋅⋅⋅⋅∘)
  | ≠0⧻
  )
  ⋅⊙⋅◌
  ▽⊸≡(≠0⧻°□)
)

# M ? Mods M
ApplyMods ← (
  =0⊸⧻
  ⨬(⍜⊡(∘◌)⊃(≡(°□⊢°□)|⋅∘|≡(°□⊣°□))
  | ⋅∘
  )
)

~FillSE {Depth Mods}

# SolMods ? Cluster M
FillC ← (
  ⊃([˜FillSE []] -1⧻|⊙∘|{})                            # Stack Cluster M Sols ? Cluster M
  ⍢(°⊂                                                 # SEntry Stack ? Stack
    ⊃(⊡FillSE.Depth⊙⋅∘|ApplyMods FillSE.Mods⊙⋅⋅∘|⊙⊙⊙∘) # ClusterPos NewM SEntry Stack Cluster M ? SEntry Stack Cluster M
    ResolveChars⤚NS                                    # Chars ClusterPos ? ClusterPos NewM
    ⊙⊃(¤|⋅¤)
    ⊃(FillSE.Depth⋅⋅⊢                                               # Depth ? Char [ClusterPos] [SEntry]
    | ≡(FillSE⊃(-1⋅⋅FillSE.Depth|⊂₃⊂⊃(⋅□|□|↯0_2 []|⋅⋅FillSE.Mods))) # NSEntries ? Chars [ClusterPos] [SEntry]
    )
    ≠0
    ⨬(≡FillSE.Mods   # Mods ? NSEntries
      ⊃(⋅⊙⊙∘|⊂⊙⋅⋅⋅∘) # Stack Cluster M NSol ? Mods Stack Cluster M Sol
    | ⊂              # NStack ? NSEntries Stack
    )
  | ≠0 ⧻
  )
  ⋅⋅⋅∘
)

# | ResolveChars′ @- "----"
# | ResolveChars′ @| "||||"

# Move1 Move2 Cur Prev
Walk′ ← ⊙◌+⨬(⊙⋅∘|⋅⊙∘)◡(≍+⊙⋅⊙∘)

# Path ? Start M
Walk ← (
  ⊃(˜⊂[[¯1 ¯1]]|⋅∘|map [[¯1 ¯1]] [1]) # Path M Visited ? Start M
  ⍢(°⊟⊸↙₂                             # Cur Prev Path ? Path
    ⊃(⊙⊙⊙∘|insert SS 1 ⊙⋅⋅⋅∘)         # Cur Prev Path M NVisited ? Cur Prev Path M Visited
    ◡(⊡⊙⋅⋅∘)                          # Ch Cur Prev Path M NVisited
    ⊗"#.F7JL-|"
    ⨬(⊙◌
    | ⊙◌
    | Walk′ [0 1] [1 0]
    | Walk′ [0 ¯1] [1 0]
    | Walk′ [0 ¯1] [¯1 0]
    | Walk′ [0 1] [¯1 0]
    | Walk′ [0 1] [0 ¯1]
    | Walk′ [1 0] [¯1 0]
    )
    ⊂
  | ¬has⊃(⊢|⋅⋅∘)
  )
  ⇌↘₁⇌
  ⊙⋅◌
)

# Ok ? At M
IsCycleAt ← ¬≍°⊟↙₂Walk

# Ok ? Mods M
IsCyclicMods ← /↥ ≡(IsCycleAt°□) ⊃(≡⊢|⋅¤)⟜ApplyMods

# ArrMods ? ArrMods M
RemoveCyclicMods ← ▽¬⤚≡IsCyclicMods⊙¤

CompResolvedM ← memo(ResolveM M)
≡&p CompResolvedM
&p""

CompClusters ← memo(Clusters CompResolvedM)
&p $"Clusters: _" ≡(⧻°□) CompClusters
&p""

CompFillCs ← memo(⍚FillC CompClusters¤CompResolvedM)
&p $"Sols per cluster: _" ≡(⧻°□) CompFillCs
&p $"Search space: _" /×≡(⧻°□) CompFillCs
&p""

z ← memo(⍚RemoveCyclicMods CompFillCs¤CompResolvedM)
&p $"Sols per cluster: _" ≡(⧻°□) z
&p $"Search space: _" /×≡(⧻°□) z
&p""
