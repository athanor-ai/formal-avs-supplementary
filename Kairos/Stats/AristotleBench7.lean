/-
Aristotle submission: the 7 paper-tier additions (2 T0 + 2 T1 + 3 T2)
to the Formal-AVS benchmark that were added after the original
48-slate Aristotle sweep. Closing these gives full /60 coverage for
Table 2 in the NeurIPS paper.

Build target: prove every theorem below axiom-clean (only propext,
Classical.choice, Quot.sound).
-/

import Mathlib
import Kairos.Stats.Basic
import Kairos.Stats.Quantization

namespace Kairos.Stats.AristotleBench7

open Real

/-! ## T0 — Mathlib-canon (2 theorems) -/

/-
`mathlib_canon_006`: positivity of the real exponential.
-/
theorem mathlib_canon_006 : ∀ (x : ℝ), 0 < Real.exp x := by
  exact Real.exp_pos

/-
`mathlib_canon_007`: integral of a non-negative function is non-negative.
-/
theorem mathlib_canon_007 :
    ∀ {f : ℝ → ℝ} (hf : ∀ x, 0 ≤ f x), 0 ≤ ∫ x, f x := by
  exact fun { f } hf => MeasureTheory.integral_nonneg hf

/-! ## T1 — single-function friendly (2 theorems) -/

/-
`equality_linear_002`: `etaAsymptotic 0 = etaHR 1`. Both reduce to `Real.sqrt (Real.log 2)`.
-/
theorem equality_linear_002 : etaAsymptotic 0 = etaHR 1 := by
  -- By definition of `etaAsymptotic` and `etaHR`, we have:
  simp [etaAsymptotic, etaHR]

/-
`nonneg_bounded_032`: integral of `Real.sqrt (x · log 2)` on `[0, b]` is non-negative.
-/
theorem nonneg_bounded_032 :
    ∀ (b : ℕ), 0 ≤ ∫ x in (0 : ℝ)..(b : ℝ), Real.sqrt (x * Real.log 2) := by
  exact fun b => intervalIntegral.integral_nonneg ( by positivity ) fun x hx => Real.sqrt_nonneg _

/-! ## T2 — single-function challenging (3 theorems) -/

/-
`monotonic_monotone_006`: monotonicity of `etaHR` in `b`.
-/
theorem monotonic_monotone_006 :
    ∀ (b₁ b₂ : ℕ), b₁ ≤ b₂ → etaHR b₁ ≤ etaHR b₂ := by
  exact fun b a => etaHR_mono b a

/-
`inequality_chain_006`: `etaBetting b ≤ etaHR b` for `b ≥ 1`.
-/
theorem inequality_chain_006 :
    ∀ (b : ℕ), 1 ≤ b → etaBetting b ≤ etaHR b := by
  exact fun b a => etaBetting_le_etaHR b a

/-
`inequality_chain_007`: `etaVector` is subadditive across bit-widths.
-/
theorem inequality_chain_007 :
    ∀ (b₁ b₂ : ℕ), etaVector (b₁ + b₂) ≤ etaVector b₁ + etaVector b₂ := by
  intro b₁ b₂
  unfold etaVector
  ring;
  rw [ Real.sqrt_le_left ] <;> ring <;> try positivity;
  rw [ Real.sq_sqrt ( by positivity ), Real.sq_sqrt ( by positivity ) ] ; rw [ ← Real.sqrt_mul ( by positivity ) ] ; ring_nf ;
  exact le_add_of_le_of_nonneg ( by push_cast; linarith ) ( by positivity )

end Kairos.Stats.AristotleBench7