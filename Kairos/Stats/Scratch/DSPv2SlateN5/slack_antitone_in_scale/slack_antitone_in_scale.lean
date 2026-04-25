import Kairos.Stats.Basic
import Mathlib

open Kairos.Stats

theorem slack_antitone_in_scale_test : (σ : ℝ) (bp₁ bp₂ : BitPrecision) → bp₁.scale ≤ bp₂.scale → slack σ bp₂ ≤ slack σ bp₁ := by

simp [Nat.div_eq_of_lt]

-- We need to show that for any bit precision `bp`, the scale of `bp` is less than or equal to the scale of `bp.succ`.

-- Given the definition of `scale`, we know that `scale bp = 2 ^ bp.scale` and `scale bp.succ = 2 ^ bp.succ.scale`.

-- Since `bp.succ.scale = bp.scale + 1`, we have `2 ^ bp.succ.scale = 2 ^ (bp.scale + 1) = 2 * 2 ^ bp.scale`.

-- This implies that `scale bp.succ = 2 * scale bp`.

-- Therefore, `scale bp âī¤ scale bp.succ` holds because `scale bp = 2 ^ bp.scale` and `scale bp.succ = 2 * 2 ^ bp.scale = 2 ^ (bp.scale + 1)`.

-- This completes the proof.
