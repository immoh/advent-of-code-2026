# Common

Waypoints     ← "roygbv"
From          ← ⊂ 0 ↘¯1
ShiftedModulo ← + 1 ◿ ⊙(-1)
Distances     ← ShiftedModulo ⧻Waypoints -
TotalDistance ← /+ Distances ⊃From∘

# Part 1

SolvePartOne ← TotalDistance⊗ Waypoints

# Part 2

OptimizeInput ← ⇌⍆ ShiftedModulo ⧻ Waypoints ⊗ Waypoints
SolvePartTwo  ← TotalDistance OptimizeInput

# Main
Input ← "vrvbvg"

# To use your puzzle input, save it to input.txt and uncomment:
# Input ← &fras "input.txt"

SolvePartOne Input
SolvePartTwo Input
