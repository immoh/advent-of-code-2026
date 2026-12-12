# Common

ParseInstruction ← ⬚0 ↙ 3⍣(
  [0 ⋕]
| [1 ⋕ °$"*_"]
| [2 ⋕ °$"/_"]
| [3 ∩⋕ °$"_->_"]
| [4 °"oct"]
| [5 °"bksp"]
)

ParseInput ← ⊜(ParseInstruction °$"[_]") ⊸≠ @\s

Append        ← + ⊙(× 10)
Multiply      ← ×
Divide        ← ⌊÷
ReplaceString ← ⍜⊜∘(≡⋅∘⊙¤) ˜⊸⦷
Replace       ← ⋕ ReplaceString ∩₃°⋕
Octal         ← /(+ × 10) ⇌⊥ 8
Bksp          ← ⌊ ÷10

ApplyOneButton ← ⨬(
  Append ⊢
| Multiply ⊢
| Divide ⊢
| ˜(Replace ⊙°⊟)
| ⋅Octal
| ⋅Bksp
) °⊂

DistinctReachableStates! ← ◴♭ ⊞˜^
ReachableWithinNPresses! ← ⊙◌ ⍥(⊸DistinctReachableStates!^) ⊙[0]

# Part 1

SolvePartOne ← /+ ReachableWithinNPresses!ApplyOneButton 3 ParseInput

# Part 2
SafeApplyOneButton ← ⊣ ▽ ⊸<10000 ⊟⤙ApplyOneButton
SolvePartTwo       ← /+ ReachableWithinNPresses!SafeApplyOneButton ∞ ParseInput

# Main

Input ← "[9] [*9] [/2] [1->9] [oct] [bksp]"

# To use your puzzle input, save it to input.txt and uncomment:
# Input ← &fras "input.txt"

SolvePartOne Input
SolvePartTwo Input
