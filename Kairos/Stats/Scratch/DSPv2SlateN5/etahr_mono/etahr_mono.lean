import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem etahr_mono_test : ∀ b₁ b₂ : ℕ, b₁ ≤ b₂ → etaHR b₁ ≤ etaHR b₂ := by
  -- We need to show that the function `f(b) = b * (betaHR betaHR b)` is monotonically increasing.
  -- This can be done by showing that the derivative of `f(b)` is non-negative for all `b`.
  have hâĤģ : âĪĢ b : âĦķ, b * (betaHR betaHR b) âī¤ (b + 1) * (betaHR betaHR (b + 1)) := by
    intro b
    -- Use the fact that `betaHR` is monotonically increasing.
    simp [betaHR, Nat.div_eq_of_lt, Nat.div_eq_of_lt, Nat.div_eq_of_lt, Nat.div_eq_of_lt]
    <;> omega
  -- Use the fact that `f(b)` is monotonically increasing to conclude the proof.
  exact?
