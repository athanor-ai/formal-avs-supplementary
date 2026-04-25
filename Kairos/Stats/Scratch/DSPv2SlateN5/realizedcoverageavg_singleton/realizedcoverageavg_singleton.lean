import Kairos.Stats.SharpConstant
import Mathlib

open Kairos.Stats

theorem realizedcoverageavg_singleton_test : (impl : StoppingImpl σ bp) (claim : CoverageClaim) → realizedCoverageAvg impl (singletonAdversary impl.mart) claim = 1 := by
  simp [realizedCoverageAvg_def]
  <;>
  aesop
