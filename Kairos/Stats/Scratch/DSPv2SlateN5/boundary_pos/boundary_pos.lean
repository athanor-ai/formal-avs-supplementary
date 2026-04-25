import Kairos.Stats.Adversarial
import Mathlib

open Kairos.Stats

theorem boundary_pos_test : (c0 : ℝ) → 0 < c0 → (t : Time) → 0 < boundary c0 t := by
  simp [boundary, Finset.sum_eq_zero]
  <;> aesop
  <;> aesop
