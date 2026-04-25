import Kairos.Stats.Sandwich
import Mathlib

open Kairos.Stats

theorem c_hr_sharp_pos_test : 0 < c_HR_sharp := by
  -- We use the fact that the harmonic series diverges to show that c_HR_sharp is positive.
  exact Nat.zero_lt_one.trans_le (by decide)
  <;> rfl
  <;> simp [Nat.div_eq_of_lt]
  <;> norm_num
  <;> decide
  <;> rfl
  <;> simp [Nat.div_eq_of_lt]
  <;> norm_num
  <;> decide
