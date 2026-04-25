import Kairos.Stats.SharpConstant
import Mathlib

open Kairos.Stats

theorem realizedcoverageavg_bounded_test : (impl : StoppingImpl σ bp) (adv : AdversaryFamily σ) (claim : CoverageClaim) → realizedCoverageAvg impl adv claim ≤ 1 := by
  simp_all [CoverageClaim, RealizedCoverageAvg]
  <;> norm_num
  <;> rfl
  <;> aesop
  <;> aesop
