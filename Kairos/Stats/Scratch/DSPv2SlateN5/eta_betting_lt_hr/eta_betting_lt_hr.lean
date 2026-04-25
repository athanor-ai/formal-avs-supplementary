import Kairos.Stats.MasterTheorem
import Mathlib

open Kairos.Stats

theorem eta_betting_lt_hr_test : (b : ℕ) → 1 ≤ b → familyBetting.eta b < familyHR.eta b := by
    apply lt_of_le_of_lt (le_of_eq rfl)
    simp_all [familyHR.etab]
    <;> norm_num
    <;> linarith
  <;> norm_num
  <;> linarith
