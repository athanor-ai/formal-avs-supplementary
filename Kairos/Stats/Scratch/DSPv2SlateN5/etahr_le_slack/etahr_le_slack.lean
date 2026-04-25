import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem etahr_le_slack_test : (σ : ℝ) (bp : BitPrecision) → 0 ≤ σ → etaHR bp.bits * 2^(-(bp.scale : ℤ)) * σ ≤ slack σ bp := by
  simp_all [pow_add, mul_assoc, mul_comm, mul_left_comm]
  <;> norm_cast
  <;> field_simp [pow_add, mul_assoc, mul_comm, mul_left_comm]
  <;> ring_nf
  <;> norm_cast
  <;> linarith
