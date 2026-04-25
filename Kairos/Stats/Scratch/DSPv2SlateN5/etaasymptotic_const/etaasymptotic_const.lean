import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem etaasymptotic_const_test : (b₁ b₂ : ℕ) → etaAsymptotic b₁ = etaAsymptotic b₂ := by simp_all [Nat.div_eq_of_lt]
<;> aesop
