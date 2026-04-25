import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem etavector_eq_sqrt_two_mul_etahr_test : (b : ℕ) → etaVector b = Real.sqrt 2 * etaHR b := by
  have hâĤģ := etaVector_eq_sqrt_two_mul_etaHR_test b
  simp_all
  <;>
    aesop
  <;>
    aesop
