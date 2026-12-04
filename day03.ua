# Part 1

ParseInput       ← =@# ⊜∘ ⊸≠@\n
IsSquareDiagonal ← /= /- ≡⇌
SquareCorners    ← ⊂ ⟜⍜(⊡ 1 ⍉)⇌
CandidateSquares ← ≡SquareCorners ▽⊸≡IsSquareDiagonal ⧅< 2
HasAllCorners    ← /× ∊
SolvePartOne     ← /+ ≡HasAllCorners ⊃¤ CandidateSquares ⊚ ParseInput

# Main

Input ← $ #.###
        $ .##.#
        $ ##.##
        $ .#.#.
        $ .##.#

# To use your puzzle input, save it to input.txt and uncomment:
# Input ← &fras "input.txt"

SolvePartOne Input
