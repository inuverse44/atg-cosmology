module
public import Mathlib.NumberTheory.NumberField.Norm
public import MinorBound
import Mathlib.Tactic.Abel

public section
open scoped NumberField
namespace AtgCosmology

variable {K : Type*} [Field K] [NumberField K]

/-- An integral multiple of an algebraic integer has the same trace multiple. -/
theorem trace_multiple (a : 𝓞 K) (c : ℤ) :
    ∃ m : ℤ, Algebra.trace ℚ K ((c : K) * (a : K)) = (c : ℚ) * m := by
  refine ⟨Algebra.trace ℤ (𝓞 K) a, ?_⟩
  rw [Algebra.coe_trace_int, ← zsmul_eq_mul, map_zsmul, zsmul_eq_mul]

/-- Distance from 1 to an integer divisible by a modulus at least two. -/
theorem trace_gap {G c : ℤ} (hc : 2 ≤ c) (hd : c ∣ G) : 1 ≤ |G - 1| := by
  by_cases hz : G = 0
  · simp [hz]
  have h := minor_abs hz hd
  rw [le_abs]
  omega

/-- The sign of the rounding error in the entrywise decomposition. -/
theorem trace_split {F : Type*} [AddCommGroup F] {G Y A R : F}
    (h : G = Y + A + R) (Z : F) :
    Y = Z + G + ((-A - Z) - R) := by
  rw [h]
  abel

end AtgCosmology
