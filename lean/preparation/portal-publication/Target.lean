import Mathlib

open scoped BigOperators
open Finset

/-- The binomial coefficient extended by zero outside the range of lower indices. -/
noncomputable def brentCubicWeightBinomial (upper : ℕ) (lower : ℤ) : ℚ :=
  if 0 ≤ lower then (upper.choose lower.toNat : ℚ) else 0

/-- The sum in arXiv:1411.1477v1, equation (5.14), over both closed integer intervals. -/
noncomputable def brentCubicWeightSum (n : ℕ) : ℚ :=
  ∑ i ∈ Icc (-(n : ℤ)) (n : ℤ), ∑ j ∈ Icc (-(n : ℤ)) (n : ℤ),
    brentCubicWeightBinomial (2 * n) ((n : ℤ) + i) *
      brentCubicWeightBinomial (2 * n) ((n : ℤ) + j) *
        |(i : ℚ) ^ 3 * (j : ℚ) ^ 3 * ((i : ℚ) ^ 2 - (j : ℚ) ^ 2)|

/-- The closed form in equation (5.14), published as equation (32). -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    let x : ℚ := n
    brentCubicWeightSum n =
      (2 * x ^ 4 * (x - 1) * (3 * x ^ 2 - 6 * x + 2)) /
        ((2 * x - 1) * (2 * x - 3)) * ((2 * n).choose n : ℚ) ^ 2
