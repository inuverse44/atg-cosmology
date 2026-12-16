module
public import Parity
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! Fixed-time flat FLRW model. Each triple carries one independent index.
The physical interpretation of the dilation and the bit weights is external. -/
public section
namespace AtgCosmology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

@[expose] noncomputable def halfPerimeter (x y z : E) : ℝ :=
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

noncomputable def eFolds (aIni a : ℝ) : ℝ := Real.log (a / aIni)

theorem remaining (aIni a aEnd : ℝ) (hi : 0 < aIni) (ha : 0 < a) (he : 0 < aEnd) :
    eFolds aIni aEnd - eFolds aIni a = Real.log (aEnd / a) := by
  unfold eFolds
  rw [Real.log_div he.ne' hi.ne', Real.log_div ha.ne' hi.ne',
      Real.log_div he.ne' ha.ne', sub_sub_sub_cancel_right]

theorem cost_efolds (aIni a : ℝ) (hi : 0 < aIni) (ha : 0 < a)
    (x y z : ι → E) (bits : ι → ℝ) :
    cost (fun i => a • x i) (fun i => a • y i) (fun i => a • z i) bits =
      aIni * Real.exp (eFolds aIni a) * cost x y z bits := by
  unfold eFolds
  rw [cost_scale a ha, Real.exp_log (div_pos ha hi), mul_div_cancel₀ _ hi.ne']

end AtgCosmology
