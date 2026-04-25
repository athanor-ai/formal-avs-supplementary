import Kairos.Stats.Tight
import Mathlib

open Kairos.Stats

theorem slacklower_nonneg_test : (σ : ℝ) (bp : BitPrecision) → 0 < σ → 0 ≤ slackLower σ bp := by
  cases bp <;> simp_all [BitPrecision.zero_lt_one]
  <;> norm_num
  <;> linarith
