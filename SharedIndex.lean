module
public import AtgCosmology

public section
namespace AtgCosmology

/-- Coefficient of the three-site diagonal after matching two wire labels. -/
def matchWire (i j k : Nat) : Nat :=
  if i = j then (if j = k then 1 else 0) else 0

theorem match_diagonal (i j k : Nat) :
    matchWire i j k = (if i = j ∧ j = k then 1 else 0) := by
  unfold matchWire
  by_cases h : i = j
  · subst j
    simp
  · simp [h]

variable {E : Type*} [NormedAddCommGroup E]

theorem wire_le_triangle (x y z : E) :
    ‖x - y‖ ≤ halfPerimeter x y z := by
  unfold halfPerimeter
  rw [le_div_iff₀ (by exact zero_lt_two), mul_two, add_assoc]
  apply add_le_add_right
  rw [← dist_eq_norm, ← dist_eq_norm, ← dist_eq_norm, dist_comm x y]
  exact dist_triangle y z x

theorem unit_triangle (x y z : E)
    (hxy : ‖x - y‖ = 1) (hyz : ‖y - z‖ = 1) (hzx : ‖z - x‖ = 1) :
    halfPerimeter x y z = 3 / 2 := by
  unfold halfPerimeter
  rw [hxy, hyz, hzx, one_add_one_eq_two, two_add_one_eq_three]

end AtgCosmology
