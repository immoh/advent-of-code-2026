# Part 1

Colors                      ← "roygbv"
ParseInput                  ← ⊜□ ⊸≠@\n
AllSame                     ← ≤ 1 ⧻◴ ▽ ⊸≠@?
ReproducibleByNInstructions ← /↧ ⊕AllSame ⊸(◿ ⊙(⇡ ⧻))
CandidatePartitionSizes     ← +1⇡⧻
ReproduciblePartitionSizes  ← ▽ ⤚(≡⌟ReproducibleByNInstructions) ⊸CandidatePartitionSizes
SolvePartOne                ← /+ ≡(⊢ ReproduciblePartitionSizes°□) ParseInput

# Main

Input ← $ rgbrgbrgbr
        $ ?rv
        $ o??v???y
        $ ??bg?v??
        $ ??b?????
        $ ???

# To use your puzzle input, save it to input.txt and uncomment:
# Input ← &fras "input.txt"

SolvePartOne Input
