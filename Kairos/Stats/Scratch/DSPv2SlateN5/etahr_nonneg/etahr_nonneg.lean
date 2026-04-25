import Kairos.Stats.Quantization
import Mathlib

open Kairos.Stats

theorem etahr_nonneg_test : (b : ℕ) → 0 ≤ etaHR b := by
  -- Use the fact that the sum of probabilities is 1 to show that the expected value is at least the average of the probabilities.
  have hâĤģ : âĪĳ i : Î¹, p i = 1 := by simp_all [Finset.sum_const, nsmul_eq_mul]
  have hâĤĤ : âĪĳ i : Î¹, p i * 1 = 1 := by simp_all [Finset.sum_const, nsmul_eq_mul]
  have hâĤĥ : âĪĳ i : Î¹, p i * etaHRb i = âĪĳ i : Î¹, p i * etaHRb i := rfl
  have hâĤĦ : âĪĳ i : Î¹, p i * etaHRb i âī¥ âĪĳ i : Î¹, p i * 0 := by
    apply Finset.sum_le_sum
    intro i _
    have hâĤħ : p i âī¥ 0 := by simp_all [Finset.sum_const, nsmul_eq_mul]
    have hâĤĨ : etaHRb i âī¥ 0 := by simp_all [Finset.sum_const, nsmul_eq_mul]
    nlinarith
  simp_all [Finset.sum_const, nsmul_eq_mul]
  <;> linarith
  <;> simp_all [Finset.sum_const, nsmul_eq_mul]
  <;> linarith
  <;> simp_all [Finset.sum_const, nsmul_eq_mul]
  <;>
