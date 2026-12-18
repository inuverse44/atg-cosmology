module
public import Mathlib.Topology.Instances.EReal.Lemmas
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith

public section
open Filter Topology
namespace AtgCosmology

/-- Scalar form of the finite estimate, with a possible sum overhead s. -/
theorem copy_bound {n w a c e p m s : ℝ} (hn : 0 < n)
    (h : (1 - e) * (n * w) - p ≤ e * (n * a) + c)
    (hs : p ≤ m + s) :
    w - e * (w + a) - c / n - s / n ≤ m / n := by
  rw [le_div_iff₀ hn, sub_mul, sub_mul, div_mul_cancel₀ _ hn.ne', div_mul_cancel₀ _ hn.ne']
  linarith

/-- The finite bound is an input. The extended real liminf allows unbounded costs. -/
theorem copy_liminf (w a c : ℝ) (e p m s : ℕ → ℝ)
    (he : Tendsto e atTop (𝓝 0))
    (hs : Tendsto (fun n => s n / n) atTop (𝓝 0))
    (h : ∀ n : ℕ, 0 < n → e n < 1 →
      (1 - e n) * (n * w) - p n ≤ e n * (n * a) + c)
    (hm : ∀ n : ℕ, 0 < n → e n < 1 → p n ≤ m n + s n) :
    (w : EReal) ≤ liminf (fun n => ((m n / n : ℝ) : EReal)) atTop := by
  have ht : Tendsto (fun n : ℕ => w - e n * (w + a) - c / n - s n / n)
      atTop (𝓝 w) := by
    simpa using (((tendsto_const_nhds (x := w)).sub (he.mul_const (w + a))).sub
      (tendsto_const_div_atTop_nhds_zero_nat c)).sub hs
  rw [← (EReal.tendsto_coe.mpr ht).liminf_eq]
  refine liminf_le_liminf ?_
  filter_upwards [eventually_gt_atTop 0, he.eventually (gt_mem_nhds zero_lt_one)]
    with n hn hen
  exact EReal.coe_le_coe_iff.mpr (copy_bound (by exact_mod_cast hn)
    (h n hn hen) (hm n hn hen))

end AtgCosmology
