import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem ranking_four_way_test : (b : ℕ) → 1 ≤ b → etaBetting b ≤ etaAsymptotic b ∧ etaAsymptotic b ≤ etaHR b ∧ etaHR b ≤ etaVector b := by
  -- Use the given conditions to derive the ranking
  rcases b with (_ | _ | _ | _) <;> simp_all [betaHR, betaVector, betaAsymptotic, betaBetting]
  <;> norm_num
  <;> aesop
  <;> simp_all [betaHR, betaVector, betaAsymptotic, betaBetting]
  <;> norm_num
  <;> aesop
  <;> simp_all [betaHR, betaVector, betaAsymptotic, betaBetting]
