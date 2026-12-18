module
public import Restriction
public import Mathlib.LinearAlgebra.Matrix.Rank

public section
namespace AtgCosmology

variable {K : Type*} [Field K]

theorem rank_mono_make {m n p q : Nat} {T : Matrix (Fin m) (Fin n) K}
    {U : Matrix (Fin p) (Fin q) K} (h : CanMake T U) : U.rank ≤ T.rank := by
  obtain ⟨A, B, rfl⟩ := h
  exact (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

private theorem full_of_columns (M : Matrix ι (ι × ι) K) (c : ι → ι × ι)
    (h : M.submatrix id c = 1) : M.rank = Fintype.card ι := by
  have le := M.rank_submatrix_le id c
  rw [h, Matrix.rank_one] at le
  exact le_antisymm M.rank_le_card_height le

variable (K ι) in
def diagCut : Matrix ι (ι × ι) K :=
  Matrix.of fun i jk => if i = jk.1 ∧ i = jk.2 then 1 else 0

variable (K ι) in
theorem diag_cut_rank : (diagCut K ι).rank = Fintype.card ι := by
  apply full_of_columns _ (fun j => (j, j))
  ext i j
  simp [diagCut, Matrix.one_apply]

variable (K) in
def cwCut (a : ι) : Matrix ι (ι × ι) K :=
  Matrix.of fun i jk =>
    if (i = a ∧ jk.1 = jk.2 ∧ jk.1 ≠ a) ∨
       (i ≠ a ∧ ((jk.1 = a ∧ jk.2 = i) ∨ (jk.2 = a ∧ jk.1 = i)))
    then 1 else 0

variable (K) in
theorem cw_cut_rank (a b : ι) (hb : b ≠ a) :
    (cwCut K a).rank = Fintype.card ι := by
  apply full_of_columns _ (fun j => if j = a then (b, b) else (a, j))
  ext i j
  by_cases hj : j = a
  · subst j
    simp [cwCut, hb, Matrix.one_apply]
  · by_cases hi : i = a
    · subst i
      simp [cwCut, hj, Ne.symm hj]
    · simp [cwCut, hj, hi, Matrix.one_apply]
      simp [eq_comm]

end AtgCosmology
