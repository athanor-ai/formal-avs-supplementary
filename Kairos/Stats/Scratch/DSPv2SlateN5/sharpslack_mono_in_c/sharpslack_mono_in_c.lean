import Kairos.Stats.SharpConstant
import Mathlib

open Kairos.Stats

theorem sharpslack_mono_in_c_test : (c₁ c₂ σ : ℝ) (bp : BitPrecision) → 0 ≤ σ → c₁ ≤ c₂ → sharpSlack c₁ σ bp ≤ sharpSlack c₂ σ bp := by
  cases bp <;> simp_all [BitPrecision.cases]
  <;> norm_num
  <;> aesop
  <;> norm_num
  <;> aesop
