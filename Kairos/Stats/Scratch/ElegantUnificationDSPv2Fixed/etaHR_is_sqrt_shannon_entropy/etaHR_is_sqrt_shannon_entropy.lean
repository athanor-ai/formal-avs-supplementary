import Kairos.Stats.ElegantUnification
import Mathlib

open Kairos.Stats

theorem etaHR_is_sqrt_shannon_entropy_test (b : ℕ) : etaHR b = Real.sqrt (shannon_entropy_of_bits b) := by
  rw [etaHR_eq_sqrt_shannon_entropy_of_bits]
  <;> simp_all [shannon_entropy_of_bits]
  <;> norm_num
  <;> rfl
  <;> simp_all [shannon_entropy_of_bits]
  <;> norm_num
  <;> rfl
