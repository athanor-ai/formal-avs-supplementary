import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem etaasymptotic_nonneg_test : (b : ℕ) → 0 ≤ etaAsymptotic b := 0:=by

  simp [Asymptotic]
  <;> aesop
  <;> aesop
