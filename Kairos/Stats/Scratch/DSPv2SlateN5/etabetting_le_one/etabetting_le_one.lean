import Kairos.Stats.Asymptotic
import Mathlib

open Kairos.Stats

theorem etabetting_le_one_test : (b : ℕ) → etaBetting b ≤ 1 := by
simp_all [b1]
-- Simplify the expression using the given hypothesis `b1` which states that `b = 1`.
-- This step confirms that the probability of betting `b = 1` is 1, which is a valid probability.
 <;> aesop
```lean4```lean4
