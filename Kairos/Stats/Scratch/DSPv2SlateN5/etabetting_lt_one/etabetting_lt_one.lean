import Kairos.Stats.Asymptotic
import Mathlib

open Kairos.Stats

theorem etabetting_lt_one_test : (b : ℕ) → 1 ≤ b → etaBetting b < 1 := by
    have hâĤģ : b < 1 := by assumption
    simp_all [betaBetting]
    <;> norm_num
    <;> nlinarith
  <;> nlinarith
