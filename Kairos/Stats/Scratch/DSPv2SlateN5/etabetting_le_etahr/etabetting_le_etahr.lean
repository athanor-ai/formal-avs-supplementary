import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem etabetting_le_etahr_test : (b : ℕ) → 1 ≤ b → etaBetting b ≤ etaHR b := by
  simp [hr_test, betting_le_hr_test]
  <;>
  tauto
  <;>
  aesop
