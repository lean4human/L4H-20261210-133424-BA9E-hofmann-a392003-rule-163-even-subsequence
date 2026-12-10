import Mathlib

open Finset

/-- The output is bit 4*l + 2*c + r of 163. -/
def rule163Cell (l c r : Bool) : Bool :=
  Nat.testBit 163 (4 * l.toNat + 2 * c.toNat + r.toNat)

/-- Evolution from a single ON cell on the integer lattice. -/
def rule163Row (g : Bool → Bool → Bool → Bool) : ℕ → ℤ → Bool
  | 0, r => decide (r = 0)
  | m + 1, r => g (rule163Row g m (r - 1)) (rule163Row g m r) (rule163Row g m (r + 1))

/-- A266753 reads the cells from -n through n, with the rightmost bit of weight 1. -/
def rule163A266753 (n : ℕ) : ℕ :=
  ∑ j ∈ range (2 * n + 1), (rule163Row rule163Cell n ((n : ℤ) - j)).toNat * 2 ^ j

/-- The explicit formula for A392003. -/
def rule163A392003 (m : ℕ) : ℚ :=
  (7 * (2 : ℚ) ^ m - 9 + 5 * (-1 : ℚ) ^ m) / 6

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → rule163A392003 (2 * n) = (rule163A266753 n : ℚ)
