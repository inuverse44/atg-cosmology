module
public import Mathlib.Data.ZMod.Basic

public section
namespace AtgCosmology

variable {I : Type*} {Port : I → Type*} {Symbol : I → Type*}

/-- The support consists of assignments constant on the ports of each label. -/
def sharedRead (pick : ∀ i, Port i) :
    {x : (∀ i, Port i → Symbol i) // ∀ i u v, x i u = x i v} ≃ (∀ i, Symbol i) where
  toFun x i := x.val i (pick i)
  invFun w := ⟨fun i _ => w i, by intros; rfl⟩
  left_inv := by
    intro x
    apply Subtype.ext
    funext i u
    exact x.property i (pick i) u
  right_inv := by intro w; rfl

theorem shared_read_bijective (pick : ∀ i, Port i) :
    Function.Bijective (fun x : {x : (∀ i, Port i → Symbol i) // ∀ i u v, x i u = x i v} =>
      fun i => x.val i (pick i)) :=
  (sharedRead (Symbol := Symbol) pick).bijective

/-- No primality assumption is needed to recover the missing symbol. -/
theorem check_unique (q : ℕ) [NeZero q] (s : ZMod q) :
    ∃! z : ZMod q, z + s = 0 := by
  refine ⟨-s, neg_add_cancel s, ?_⟩
  intro z hz
  exact eq_neg_of_add_eq_zero_left hz

/-- A finite sweep with a prescribed local rule has exactly one run. -/
theorem sweep_unique {A : Type*} (n : ℕ)
    (rule : ∀ i : Fin n, (Fin i.val → A) → A) :
    ∃! x : Fin n → A, ∀ i, x i = rule i (fun j => x (j.castLT (j.isLt.trans i.isLt))) := by
  let run : ∀ i : Fin n, A := WellFounded.fix (measure (fun i : Fin n => i.val)).wf
    (fun i rec => rule i (fun j => rec (j.castLT (j.isLt.trans i.isLt)) j.isLt))
  have step (i : Fin n) : run i = rule i (fun j => run (j.castLT (j.isLt.trans i.isLt))) := by
    unfold run
    rw [WellFounded.fix_eq]
  refine ⟨run, step, ?_⟩
  intro x hx
  funext i
  induction i using (measure (fun i : Fin n => i.val)).wf.induction with
  | h i ih =>
    rw [hx i, step i]
    congr 1
    funext j
    exact ih _ j.isLt

end AtgCosmology
