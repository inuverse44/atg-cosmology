module
public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

public section
namespace AtgCosmology

/-- Every specialization of the outer product has vanishing minor. -/
theorem outer_minor {R : Type*} [CommRing R] (a b c d : R) :
    (a*c)*(b*d) - (a*d)*(b*c) = 0 := by ring

/-- Entrywise rounding at a strict half-unit threshold can destroy this. -/
theorem rounded_minor :
    |(3/5 : ℚ) - 1| < 1/2 ∧ |(9/25 : ℚ) - 0| < 1/2 ∧
    (1 : ℚ)*0 - 1*1 = -1 := by norm_num

/-- Cost after at most two sets of exceptional factors of size g²t each. -/
theorem retained_cost {w g t k : ℝ} (hg : 0 ≤ g) (hs : g ≤ 1/5)
    (ht : 0 ≤ t) (hk : k ≤ g^2*t) :
    (t-2*k)*(w-g) + 2*k*(w+1) ≤ t*(w-g/2) := by
  have h : 2*g*(1+g) ≤ 1/2 := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_right hk (show 0 ≤ 1+g by linarith),
    mul_le_mul_of_nonneg_right h (mul_nonneg hg ht)]

/-- Recover both coefficients from the two distinct square roots. -/
theorem two_sheets {F : Type*} [Field F] [CharZero F] (u v b : F) (hb : b ≠ 0) :
    ((u+b*v)+(u-b*v))/2 = u ∧ ((u+b*v)-(u-b*v))/(2*b) = v := by
  constructor
  · rw [div_eq_iff (by norm_num : (2 : F) ≠ 0)]
    ring
  · rw [div_eq_iff (mul_ne_zero (by norm_num) hb)]
    ring

end AtgCosmology
