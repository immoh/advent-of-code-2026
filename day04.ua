# Common

AllKnownSame                ← ≤ 1 ⧻◴ ▽ ⊸≠@?
ReproducibleByNInstructions ← /↧ ⊕AllKnownSame ⊸(◿ ⊙(⇡ ⧻))
MinPartitionSize            ← ⊙◌ ⍢(+1|¬ReproducibleByNInstructions) 1

# Part 1

ParseInputOne ← ⊜□ ⊸≠@\n
SolvePartOne  ← /+ ≡◇MinPartitionSize ParseInputOne

# Part 2

ParseInputTwo ← ▽ ⊸≠@\n
SolvePartTwo  ← MinPartitionSize ParseInputTwo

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
SolvePartTwo Input
