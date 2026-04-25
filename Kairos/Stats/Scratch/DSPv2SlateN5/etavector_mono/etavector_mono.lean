import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem etavector_mono_test : ∀ b₁ b₂ : ℕ, b₁ ≤ b₂ → etaVector b₁ ≤ etaVector b₂ := by
simp_all [Vector.cons]
<;> aesop
