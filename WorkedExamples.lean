module
public import Places
public import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic.Ring

public section
namespace AtgCosmology

theorem pell_step (a b : ℤ) :
    (3*a + 4*b)^2 - 2*(2*a + 3*b)^2 = a^2 - 2*b^2 := by ring

theorem conjugate_error {a b : ℝ} (h : a^2 - 2*b^2 = 1) :
    ((a + b * Real.sqrt 2) / (2*a)) * ((a - b * Real.sqrt 2) / (2*a))
      = 1 / (2*a)^2 := by
  rw [div_mul_div_comm, quadratic_pair, h, sq (2*a)]

variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [CommRing R]

def recordAt (R : Type*) [CommRing R] (i : ι) : Matrix ι ι R :=
  Matrix.diagonal (fun j => if j = i then 1 else 0)

theorem recorded_entry (M : Matrix ι ι R) (x y i j : ι) :
    (recordAt R y * M * recordAt R x) i j =
      if i = y ∧ j = x then M i j else 0 := by
  simp only [recordAt, Matrix.mul_diagonal, Matrix.diagonal_mul]
  split_ifs <;> simp_all

theorem forget_record (M : Matrix ι ι R) :
    (∑ y : ι, ∑ x : ι, recordAt R y * M * recordAt R x) = M := by
  ext i j
  simp [Matrix.sum_apply, recorded_entry, ite_and]

end AtgCosmology
