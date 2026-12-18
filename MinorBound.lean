module
public import Mathlib.LinearAlgebra.Matrix.Rank

public section
namespace AtgCosmology
variable {s : ℕ}

@[expose] def mixRows (G A : Matrix (Fin s) (Fin s) ℤ) (t : Finset (Fin s)) :
    Matrix (Fin s) (Fin s) ℤ := Matrix.of (t.piecewise G A)

theorem mix_scale (G A : Matrix (Fin s) (Fin s) ℤ) (t : Finset (Fin s)) (c : ℤ) :
    (mixRows (c • G) A t).det = c ^ t.card * (mixRows G A t).det := by
  let v := fun i => if i ∈ t then c else (1 : ℤ)
  have h : mixRows (c • G) A t =
      Matrix.of (fun i j => v i * mixRows G A t i j) := by
    ext i j
    by_cases hi : i ∈ t
    · simp only [mixRows, Matrix.of_apply, Finset.piecewise, hi, ite_true, v, Matrix.smul_apply, smul_eq_mul]
    · simp [mixRows, v, Finset.piecewise, hi]
  rw [h, Matrix.det_mul_column]
  simp [v]

theorem mix_vanish (G A : Matrix (Fin s) (Fin s) ℤ) (t : Finset (Fin s))
    (h : t.card < s - A.rank) : (mixRows G A t).det = 0 := by
  classical
  let P : Matrix (↥(tᶜ)) (Fin s) ℤ :=
    (1 : Matrix (Fin s) (Fin s) ℤ).submatrix Subtype.val id
  have hr : P.rank = s - t.card := by
    have hm : P * P.transpose = 1 := by
      ext i j
      simp [P, Matrix.mul_apply, Matrix.one_apply]
    have hl := Matrix.rank_mul_le_left P P.transpose
    rw [hm, Matrix.rank_one] at hl
    simpa using le_antisymm P.rank_le_card_height hl
  have eq : P * mixRows G A t = P * A := by
    ext i j
    have hi : i.val ∉ t := Finset.mem_compl.mp i.property
    simp [P, Matrix.mul_apply, Matrix.one_apply, mixRows, Finset.piecewise, hi]
  by_contra hn
  have le := Matrix.rank_mul_le_right P A
  rw [← eq, Matrix.rank_mul_eq_left_of_det_ne_zero _ _ hn, hr] at le
  omega

theorem minor_dvd (G A : Matrix (Fin s) (Fin s) ℤ) (c : ℤ) :
    c ^ (s - A.rank) ∣ (c • G + A).det := by
  have expand : (c • G + A).det =
      ∑ t : Finset (Fin s), (mixRows (c • G) A t).det :=
    Matrix.detRowAlternating.toMultilinearMap.map_add_univ (c • G) A
  rw [expand]
  apply Finset.dvd_sum
  intro t _
  rw [mix_scale]
  rcases lt_or_ge t.card (s - A.rank) with h | h
  · rw [mix_vanish G A t h, mul_zero]
    exact dvd_zero _
  · exact dvd_mul_of_dvd_left (pow_dvd_pow c h) _

theorem minor_abs {D c : ℤ} (hD : D ≠ 0) (h : c ∣ D) :
    c.natAbs ≤ D.natAbs := by
  apply Nat.le_of_dvd (Int.natAbs_pos.mpr hD)
  obtain ⟨k, rfl⟩ := h
  rw [Int.natAbs_mul]
  exact dvd_mul_right _ _

end AtgCosmology
