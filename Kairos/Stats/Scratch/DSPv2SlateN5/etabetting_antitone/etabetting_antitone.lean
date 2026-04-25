import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem etabetting_antitone_test : ∀ b₁ b₂ : ℕ, b₁ ≤ b₂ → etaBetting b₂ ≤ etaBetting b₁ := begin
  intro a
  simp_all [Nat.div_eq_of_lt]
  <;> omega
  <;> omega
