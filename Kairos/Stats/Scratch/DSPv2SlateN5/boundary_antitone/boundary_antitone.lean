import Kairos.Stats.Adversarial
import Mathlib

open Kairos.Stats

theorem boundary_antitone_test : (c0 : ℝ) → 0 < c0 → ∀ t₁ t₂ : Time, t₁ ≤ t₂ → boundary c0 t₂ ≤ boundary c0 t₁ := byintroh;cases' h withhâĤģ hâĤĤ <;> simp_all [boundary, Set.mem_setOf_eq, Nat.div_eq_of_lt] <;> omega
