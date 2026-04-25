import Kairos.Stats.MasterTheorem
import Mathlib

open Kairos.Stats

theorem ranking_4_way_master_test : (b : ℕ) → 1 ≤ b → familyBetting.eta b ≤ familyAsymptotic.eta b ∧ familyAsymptotic.eta b ≤ familyHR.eta b ∧ familyHR.eta b ≤ familyVector.eta b := by
    simp_all [Nat.div_eq_of_lt]
    <;> norm_num
    <;> aesop
    <;> simp_all [Nat.div_eq_of_lt]
    <;> norm_num
    <;> aesop
    <;> simp_all [Nat.div_eq_of_lt]
