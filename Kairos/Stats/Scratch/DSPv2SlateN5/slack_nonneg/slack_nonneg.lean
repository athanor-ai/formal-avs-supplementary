import Kairos.Stats.Basic
import Mathlib

open Kairos.Stats

theorem slack_nonneg_test : (σ : ℝ) (bp : BitPrecision) → 0 ≤ σ → 0 ≤ slack σ bp := by
  simp [BitPrecision.zero]
  <;> aesop
  <;> simp_all [BitPrecision.zero]
  <;> aesop
  <;> simp_all [BitPrecision.zero]
