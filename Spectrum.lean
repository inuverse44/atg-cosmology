module
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! Real-valued calculations for positive spectral evaluations only.
    Zero tensors have value −∞ in the text and are treated separately. -/
public section
namespace AtgCosmology

noncomputable def score (δ x : ℝ) : ℝ := δ * (Real.log x / Real.log 2)

theorem score_mul (δ : ℝ) {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    score δ (x * y) = score δ x + score δ y := by
  unfold score
  rw [Real.log_mul hx.ne' hy.ne', add_div, mul_add]

theorem score_pow (δ : ℝ) {x : ℝ} (hx : 0 < x) (n : ℕ) :
    score δ (x ^ n) = n * score δ x := by
  induction n with
  | zero => simp [score]
  | succ n ih =>
    rw [pow_succ, score_mul δ (pow_pos hx n) hx, ih, Nat.cast_succ, add_mul, one_mul]

theorem score_sum_bound {ι : Type*} [Fintype ι] (f : ι → ℝ)
    {δ z M : ℝ} (hδ : 0 ≤ δ) (hz : 0 < z)
    (hs : z ≤ ∑ i, f i) (hM : 0 < M) (hb : ∀ i, f i ≤ M) :
    score δ z ≤ score δ M + score δ (Fintype.card ι) := by
  have h : z ≤ M * (Fintype.card ι : ℝ) := by
    refine hs.trans ((Finset.sum_le_sum (s := Finset.univ)
      (fun i _ => hb i)).trans ?_)
    simp [mul_comm]
  have hc : 0 < (Fintype.card ι : ℝ) :=
    pos_of_mul_pos_right (hz.trans_le h) hM.le
  rw [← score_mul δ hM hc]
  exact mul_le_mul_of_nonneg_left
    (div_le_div_of_nonneg_right (Real.log_le_log hz h)
      (Real.log_nonneg (by norm_num))) hδ

end AtgCosmology
