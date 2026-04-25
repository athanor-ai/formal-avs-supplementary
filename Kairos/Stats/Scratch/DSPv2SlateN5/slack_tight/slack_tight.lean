import Kairos.Stats.Tight
import Mathlib

open Kairos.Stats

theorem slack_tight_test : (σ : ℝ) (bp : BitPrecision) → 0 < σ → slackLower σ bp ≤ slack σ bp ∧ slack σ bp ≤ 4 * slackLower σ bp + 2^(-(bp.scale : ℤ)) := by
  norm_num
  <;> cases bp <;> simp_all [Nat.pow_succ]
  <;> norm_num
  <;> positivity
  <;> linarith
  <;> norm_num
  <;> positivity
  <;> linarith
