import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem etaasymptotic_le_etahr_test : (b : ℕ) → 1 ≤ b → etaAsymptotic b ≤ etaHR b := by
  simp_all [Nat.div_eq_of_lt]
  <;> omega
  <;> norm_num
  <;> omega
