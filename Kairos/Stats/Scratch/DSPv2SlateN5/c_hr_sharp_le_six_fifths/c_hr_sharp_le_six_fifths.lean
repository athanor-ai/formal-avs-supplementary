import Kairos.Stats.Asymptotic
import Mathlib

open Kairos.Stats

theorem c_hr_sharp_le_six_fifths_test : Real.sqrt (2 * Real.log 2) ≤ 6 / 5 := by
norm_num
  <;>
    rw [Real.sqrt_le_left] <;>
      norm_num <;>
        norm_num <;>
          nlinarith [Real.log_two_gt_d9]
  <;>
