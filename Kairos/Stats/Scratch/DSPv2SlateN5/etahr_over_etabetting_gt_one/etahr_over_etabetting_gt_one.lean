import Kairos.Stats.Asymptotic
import Mathlib

open Kairos.Stats

theorem etahr_over_etabetting_gt_one_test : (b : ℕ) → 2 ≤ b → 1 < etaHR b / etaBetting b := by
  simp_all [div_eq_mul_inv]
  <;> norm_num
  <;> ring_nf
  <;> norm_num
  <;> nlinarith
  <;> nlinarith
