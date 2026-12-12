# Part 1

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

DistinctReachableStates     ← ◴♭ ⊞(˜ApplyOneButton)
ReachableWithinThreePresses ← ⊙◌ ⍥(⊸DistinctReachableStates)3 [0]
SolvePartOne                ← /+ ReachableWithinThreePresses ParseInput

# Main

Input ← "[9] [*9] [/2] [1->9] [oct] [bksp]"

# To use your puzzle input, save it to input.txt and uncomment:
# Input ← &fras "input.txt"

SolvePartOne Input
