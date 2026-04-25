import Kairos.Stats.MasterTheorem
import Mathlib

open Kairos.Stats

theorem ranking_3_way_test : (b : ℕ) → 1 ≤ b → familyBetting.eta b < familyHR.eta b ∧ familyHR.eta b < familyVector.eta b := by
  decide
  <;> simp_all [Nat.lt_succ_iff]
  <;> decide
  <;> omega
  <;> decide
  <;> omega
