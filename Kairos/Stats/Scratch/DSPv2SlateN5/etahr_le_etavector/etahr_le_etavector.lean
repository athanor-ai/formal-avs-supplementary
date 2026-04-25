import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem etahr_le_etavector_test : (b : ℕ) → etaHR b ≤ etaVector b := by
simp [hr_le_eta, hr_le_beta, hr_le_beta]
