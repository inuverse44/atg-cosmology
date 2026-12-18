module
public import Mathlib.Data.Matrix.Basic

public section
namespace AtgCosmology

variable {K : Type*} [Field K]
variable {m n p q r s : Nat}

@[expose] def CanMake (T : Matrix (Fin m) (Fin n) K)
    (U : Matrix (Fin p) (Fin q) K) : Prop :=
  ∃ (A : Matrix (Fin p) (Fin m) K) (B : Matrix (Fin q) (Fin n) K),
    U = A * T * B.transpose

theorem make_refl (T : Matrix (Fin m) (Fin n) K) : CanMake T T := by
  refine ⟨1, 1, ?_⟩
  simp

theorem make_trans {T : Matrix (Fin m) (Fin n) K}
    {U : Matrix (Fin p) (Fin q) K} {V : Matrix (Fin r) (Fin s) K}
    (h : CanMake T U) (g : CanMake U V) : CanMake T V := by
  obtain ⟨A, B, hU⟩ := h
  obtain ⟨C, D, hV⟩ := g
  refine ⟨C * A, D * B, ?_⟩
  rw [hV, hU, Matrix.transpose_mul]
  simp only [Matrix.mul_assoc]

theorem no_split_match (a b c d : K)
    (h11 : a * c = 1) (h12 : a * d = 0) (h22 : b * d = 1) : False := by
  rcases mul_eq_zero.mp h12 with ha | hd
  · rw [ha, zero_mul] at h11
    exact zero_ne_one h11
  · rw [hd, mul_zero] at h22
    exact zero_ne_one h22

end AtgCosmology
