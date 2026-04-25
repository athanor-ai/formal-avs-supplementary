import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem etabetting_pos_test : (b : ℕ) → 0 < etaBetting b := by
  simp [etaBetting]
  <;> positivity
  <;> simp_all [mul_pos, zero_lt_one]
  <;> norm_num
  <;> linarith
  <;> simp_all [mul_pos, zero_lt_one]
  <;> norm_num
  <;> linarith
