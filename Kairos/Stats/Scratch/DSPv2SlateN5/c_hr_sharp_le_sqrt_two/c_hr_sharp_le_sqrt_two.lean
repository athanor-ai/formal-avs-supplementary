import Kairos.Stats.Asymptotic
import Mathlib

open Kairos.Stats

theorem c_hr_sharp_le_sqrt_two_test : Real.sqrt (2 * Real.log 2) ≤ Real.sqrt 2 := by

-- Use the fact that the square root function is strictly increasing.
have hâĤģ : 0 âī¤ Real.log 2 := Real.log_nonneg (by norm_num)
have hâĤĤ : 0 âī¤ Real.sqrt 2 := Real.sqrt_nonneg 2
have hâĤĥ : Real.sqrt 2 âī¥ 0 := Real.sqrt_nonneg 2
-- Use the fact that the square root function is strictly increasing.
have hâĤĦ : Real.sqrt (2 * Real.log 2) âī¤ Real.sqrt 2 := by
  apply Real.sqrt_le_sqrt
  -- Show that 2 * Real.log 2 âī¤ 2
  have hâĤħ : Real.log 2 âī¤ 1 := by
    -- Use the fact that Real.log 2 âī¤ 1
    nlinarith [Real.log_le_sub_one_of_pos (by norm_num : (0 : âĦĿ) < 2)]
  nlinarith
