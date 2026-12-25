```uiua
# Use swith to jump in between which numbers 11 is. This is done by first
# computing above how many of elements 11 is above:
# /+≥[10 100] 11
# /+[1 0]
# 1
# And then jumping to that swhich function.
⨬("small"|"medium"|"large")/+≥[10 100] 11
```

```uiua
# Split the string on `,`. This is done by undoing format "_,_", recursively
(well un-reduced).
°/$"_,_" "a,b,c"
```

```uiua
# Simple pattern matching -- check with what letter string starts and return
# branch number
"abc"
⍣( #
  1°$"a_"
| 2°$"b_"
| 3°$"c_"
| 4
)
⊙⋅
```

```uiua
# Use assert for more complex checks.
@? @a
⍣(
  ⍩1˙⍤= # If two values are the same.
| ⍩2˙⍤=@?◌ # If second value is `?`.
| ⍩3˙⍤=@? # If first value is `?`.
| 4 # Otherwise
)
```

```uiua
# Puth the next three values to an array.
⊟₃ 1 2 3
# Put array values to stack.
°⊟ [1 2 3]
```

```uiua
# Swap 2 top most stack values.
⊂ ⊃⋅∘∘ 2 1
[1 2]
# Most of the time is better to use `bakwards`
# To flip order of first two arguments of the function.
˜⊂ 2 1
[1 2]
```

```uiua
# Multiple the second value by 10
⍜(⊡2|×10) [1 2 3 4]
```

```uiua
# Add second and 4th values together.
+⋅⊙⋅∘ 1 2 3 4
```

```
# Output comments: additional # after the comment symbol (below its 2
# additional `#`s). After code is run, interpreter will show that many (2 in
# this case) values from the stack.
1 2 3
###
```

```
# Create array by repeating a character 3 times.
↯3@.
"..."

# Transform matrix elements to its coordinates.
⇡△[1_2 3_4]
╭─
╷ 0 0  1 0
╷ 0 1  1 1
           ╯
```
