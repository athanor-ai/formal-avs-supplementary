import Kairos.Stats.Asymptotic
import Mathlib

open Kairos.Stats

theorem c_hr_sharp_ge_one_test : Real.sqrt (2 * Real.log 2) ≥ 1 := by
  have h : Real.sqrt (2 * Real.log 2) âī¥ 1 := by
    apply Real.le_sqrt_of_sq_le
    have h1 : (1 : âĦĿ) âī¤ 2 := by norm_num
    have h2 : (0 : âĦĿ) âī¤ Real.log 2 := Real.log_nonneg (by norm_num)
    nlinarith [Real.log_le_sub_one_of_pos (by norm_num : (0 : âĦĿ) < 2)]
  exact h
