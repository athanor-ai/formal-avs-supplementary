import Kairos.Stats.Sandwich
import Mathlib

open Kairos.Stats

theorem c_betting_sharp_pos_test : 0 < c_betting_sharp := by
  norm_num
  <;> simp [c_betting_sharp]
  <;> norm_num
  <;> linarith [c_betting_sharp_pos]
  <;> linarith [c_betting_sharp_pos]
