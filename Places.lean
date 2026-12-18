module
public import Mathlib.NumberTheory.NumberField.ProductFormula
public import Mathlib.NumberTheory.Padics.PadicNorm
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Ring

public section
namespace AtgCosmology

theorem quadratic_pair (a b : ℝ) :
    (a + b * Real.sqrt 2) * (a - b * Real.sqrt 2) = a^2 - 2 * b^2 := by
  rw [← sq_sub_sq, mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  ring

theorem congruence_norm (p : ℕ) [Fact p.Prime] (m n : ℤ) (q : ℕ) :
    (p : ℤ)^q ∣ m - n ↔ padicNorm p ((m : ℚ) - n) ≤ (p : ℚ)^(-(q : ℤ)) := by
  simpa using (padicNorm.dvd_iff_norm_le (p := p) (n := q) (z := m - n))

open NumberField NumberField.FinitePlace

/-- The finite factors already include local multiplicity in Mathlib. -/
theorem place_balance {K : Type*} [Field K] [NumberField K] {x : K} (hx : x ≠ 0) :
    (∏ w : InfinitePlace K, w x ^ w.mult) = (∏ᶠ w : FinitePlace K, w x)⁻¹ :=
  eq_inv_of_mul_eq_one_left (NumberField.prod_abs_eq_one hx)

end AtgCosmology
