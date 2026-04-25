import Kairos.Stats.SharpConstant
import Mathlib

open Kairos.Stats

theorem sharpslack_nonneg_test : (c σ : ℝ) (bp : BitPrecision) → 0 ≤ c → 0 ≤ σ → 0 ≤ sharpSlack c σ bp := by
  cases c <;> cases bpf <;> norm_num
  <;> simp_all [BitPrecision, sharpSlack]
  <;> norm_num
  <;> aesop
  <;> norm_num
  <;> aesop
