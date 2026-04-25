import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem quantizereal_lower_bound_test : (s : ℕ) (x : ℝ) → 0 ≤ x → 0 ≤ quantizeReal s x + (2 : ℝ)^(-(s : ℤ)) := by

  have hâĤĢ := quantizeReals x
  have hâĤģ := hâĤĢ
  have hâĤĤ := hâĤģ
  have hâĤĥ := hâĤĤ
  norm_cast at hâĤĢ hâĤģ hâĤĤ hâĤĥ âĬ¢
  <;> simp_all [pow_add, pow_mul, mul_assoc, mul_comm, mul_left_comm]
  <;> nlinarith [pow_pos (by norm_num : (0 : âĦĿ) < 2) s, pow_pos (by norm_num : (0 : âĦĿ) < 2) (-s)]
