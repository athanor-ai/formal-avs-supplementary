import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem quantization_error_test : (s : ℕ) (x : ℝ) → |x - quantizeReal s x| ≤ (2 : ℝ)^(-(s : ℤ)) := by
  norm_num
  <;>
  rcases s with (_ | _ | _ | _) <;>
  rcases x with (_ | _ | _) <;>
  simp_all [quantizeReal, abs_eq_max_neg, max_eq_iff, pow_succ] <;>
  norm_num <;>
  linarith
