-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.StatisticalMechanics.CellularAutomata.Rule163EvenSubsequence

open D5.S0.Automata.RuleThirtyTwentyTwoMersenneSignRefutation (row)
open D5.S3.StatisticalMechanics.CellularAutomata.Rule163EvenSubsequence (A B claim result rule163)

private theorem rule163_row_eq (n : ℕ) (r : ℤ) :
    rule163Row rule163Cell n r = row rule163 n r := by
  induction n generalizing r with
  | zero =>
      by_cases h : r = 0 <;> simp [rule163Row, row, h, eq_comm]
  | succ n ih =>
      rw [rule163Row, row, ih (r - 1), ih r, ih (r + 1)] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n hn
  have upstream := result
  unfold claim at upstream
  have hA : rule163A266753 n = A n := by
    unfold rule163A266753 A
    simp only [rule163_row_eq]
  calc
    rule163A392003 (2 * n) = B (2 * n) := rfl
    _ = (A n : ℚ) := upstream.1 n hn
    _ = (rule163A266753 n : ℚ) := by rw [hA]
