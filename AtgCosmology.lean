module
public import Mathlib.Analysis.Normed.Module.Basic

/-! Fixed-time flat FLRW model. Each triple carries one independent index.
The physical interpretation of the dilation and the bit weights is external. -/
public section
namespace AtgCosmology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

noncomputable def halfPerimeter (x y z : E) : ℝ :=
  (‖x - y‖ + ‖y - z‖ + ‖z - x‖) / 2

theorem edge_scale (a : ℝ) (ha : 0 < a) (x y : E) :
    ‖a • x - a • y‖ = a * ‖x - y‖ := by
  rw [← smul_sub, norm_smul, Real.norm_eq_abs, abs_of_pos ha]

theorem triangle_scale (a : ℝ) (ha : 0 < a) (x y z : E) :
    halfPerimeter (a • x) (a • y) (a • z) = a * halfPerimeter x y z := by
  unfold halfPerimeter
  simp only [edge_scale a ha, ← mul_div_assoc, mul_add]

variable {ι : Type*} [Fintype ι]

noncomputable def cost (x y z : ι → E) (bits : ι → ℝ) : ℝ :=
  ∑ i, halfPerimeter (x i) (y i) (z i) * bits i

theorem cost_scale (a : ℝ) (ha : 0 < a) (x y z : ι → E) (bits : ι → ℝ) :
    cost (fun i => a • x i) (fun i => a • y i) (fun i => a • z i) bits =
      a * cost x y z bits := by
  unfold cost
  rw [Finset.mul_sum]
  simp only [triangle_scale a ha, mul_assoc]

end AtgCosmology
