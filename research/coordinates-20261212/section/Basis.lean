import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.Ring

/-!
Exchange coordinate bases while retaining one prescribed coordinate.
A row is an original coordinate expressed in the current basis.
The current basis positions label the columns. A pivot exchanges
the coordinate assigned to one position for an original coordinate.
No number-theoretic theorem enters this finite calculation.
-/
namespace Erasure.Basis
open Finset
variable {ι κ : Type} [Fintype ι] [DecidableEq κ]

def pivot (A : ι → κ → ℚ) (p : ι) (k : κ) (i : ι) (j : κ) : ℚ :=
  if j = k then A i k / A p k else A i j - A i k / A p k * A p j

def active (A : ι → κ → ℚ) (j : κ) := (∑ i, A i j) ≠ 0

inductive CanExpose (a : κ) : (ι → κ → ℚ) → Prop
  | done {A} : active A a → CanExpose a A
  | step {A} (p : ι) (k : κ) : k ≠ a → A p k ≠ 0 →
      CanExpose a (pivot A p k) → CanExpose a A

inductive Reach (A : ι → κ → ℚ) (a : κ) : ℕ → κ → Prop
  | start : Reach A a 0 a
  | edge {n i j} (p : ι) : Reach A a n i → A p i ≠ 0 → A p j ≠ 0 →
      Reach A a (n+1) j

variable {A : ι → κ → ℚ} {a i j k : κ} {p : ι} {n : ℕ}

omit [Fintype ι] in
/-- Earlier paths continue to work if they could not have reached k. -/
theorem keep (h : Reach A a n j)
    (hk : ∀ m ≤ n, ¬Reach A a m k) (p : ι) :
    Reach (pivot A p k) a n j := by
  induction h with
  | start => exact .start
  | @edge t i j q hi hqi hqj ih =>
    have h0 : A q k = 0 := by
      by_contra hh
      exact hk (t+1) le_rfl (.edge q hi hqi hh)
    have h1 : i ≠ k := by intro he; exact hqi (he ▸ h0)
    have h2 : j ≠ k := by intro he; exact hqj (he ▸ h0)
    exact .edge q (ih (fun m hm => hk m (Nat.le_succ_of_le hm)))
      (by simpa [pivot,h1,h0] using hqi) (by simpa [pivot,h2,h0] using hqj)

theorem move (hk : active A k) (hj : ¬active A j)
    (hpk : A p k ≠ 0) (hpj : A p j ≠ 0) :
    active (pivot A p k) j := by
  have hjk : j ≠ k := by intro h; subst j; contradiction
  unfold active at *
  have h0 := not_not.mp hj
  simp only [pivot, ite_eq_right hjk, sum_sub_distrib, div_eq_mul_inv, ← sum_mul, h0]
  exact sub_ne_zero.mpr (Ne.symm (mul_ne_zero
    (mul_ne_zero hk (inv_ne_zero hpk)) hpj))

theorem reach_active (h : Reach A a n k) (hk : active A k) :
    CanExpose a A := by
  induction n generalizing A k with
  | zero =>
    cases h
    exact .done hk
  | succ n ih =>
    by_cases he : ∃ j, Reach A a n j ∧ active A j
    · obtain ⟨j, hj, ha⟩ := he
      exact ih hj ha
    cases h with
    | @edge _ i k p hi hpi hpk =>
      have hpad (m : ℕ) (hm : m ≤ n) (r : Reach A a m k) : Reach A a n k := by
        clear ih he hi
        induction n, hm using Nat.le_induction with
        | base => exact r
        | succ t _ hh => exact .edge p hh hpk hpk
      have hnone (m : ℕ) (hm : m ≤ n) (r : Reach A a m k) : False :=
        he ⟨k,hpad m hm r,hk⟩
      have hka : k ≠ a := by intro heq; subst k; exact hnone 0 (Nat.zero_le _) .start
      exact .step p k hka hpk (ih (keep hi hnone p)
        (move hk (fun hp => he ⟨i,hi,hp⟩) hpk hpi))

/-- No vanishing row sum implies that a prescribed position
can be made active by pivots elsewhere. -/
theorem expose (ha : ∃ i, A i a ≠ 0)
    (h : ∀ s : Finset ι, s.Nonempty → ∃ j, (∑ i ∈ s, A i j) ≠ 0) :
    CanExpose a A := by
  classical
  let R := fun j => ∃ n, Reach A a n j
  let S := univ.filter fun i => ∃ j, R j ∧ A i j ≠ 0
  have hS : S.Nonempty := by
    obtain ⟨i, hi⟩ := ha
    exact ⟨i, mem_filter.mpr ⟨mem_univ _,a,⟨0,.start⟩,hi⟩⟩
  obtain ⟨j,hj⟩ := h S hS
  have hr : R j := by
    by_contra hnj
    apply hj
    apply sum_eq_zero
    intro i hi
    obtain ⟨k,⟨n,hk⟩,hik⟩ := (mem_filter.mp hi).2
    by_contra hij
    exact hnj ⟨n+1,.edge i hk hik hij⟩
  have hs : active A j := by
    unfold active
    convert hj using 1
    symm
    apply sum_subset (subset_univ _)
    intro i _ hi
    by_contra hij
    exact hi (mem_filter.mpr ⟨mem_univ _,j,hr,hij⟩)
  obtain ⟨n,hn⟩ := hr
  exact reach_active hn hs

omit [Fintype ι] in
/-- In the new coordinate table the exchanged row is a unit row.
All the retained unit rows are unchanged. -/
theorem pivot_basis {b : κ → ι}
    (hb : ∀ l j, A (b l) j = if j = l then 1 else 0)
    (hpk : A p k ≠ 0) (l j : κ) :
    pivot A p k (if l = k then p else b l) j = if j = l then 1 else 0 := by
  by_cases hl : l = k
  · subst l
    simp [pivot,hpk]
  · simp [pivot,hl,hb,Ne.symm hl]
    intro he
    subst j
    exact Ne.symm hl

variable [Fintype κ]

def represents (b : κ → ι) (A : ι → κ → ℚ) (x : ι → ℚ) :=
  ∀ i, x i = ∑ j, A i j * x (b j)

omit [Fintype ι] in
theorem pivot_represents {b : κ → ι} {x : ι → ℚ} (hx : represents b A x)
    (hpk : A p k ≠ 0) :
    represents (fun j => if j = k then p else b j) (pivot A p k) x := by
  intro i
  let t := A i k / A p k
  have hm : t * A p k = A i k := div_mul_cancel₀ _ hpk
  have he (j : κ) :
      pivot A p k i j * x (if j = k then p else b j) =
       A i j * x (b j) - t * (A p j * x (b j)) + (if j = k then t * x p else 0) := by
    by_cases h : j = k
    · subst j
      rw [← mul_assoc t, hm]
      simp [pivot,t]
    · simp only [pivot, ite_eq_right h, add_zero, t]
      ring
  simp_rw [he]
  rw [sum_add_distrib,sum_sub_distrib,← mul_sum,← hx i,← hx p]
  simp

def adapted (a : κ) (c : ι) (V : (ι → ℚ) → Prop) (b : κ → ι) (A : ι → κ → ℚ) :=
  b a = c ∧ (∀ l j, A (b l) j = if j = l then 1 else 0) ∧
    ∀ x, V x → represents b A x

theorem finish {c : ι} {V : (ι → ℚ) → Prop} {b : κ → ι}
    (h : CanExpose a A) (hA : adapted a c V b A) :
    ∃ b' A', adapted a c V b' A' ∧ active A' a := by
  induction h generalizing b with
  | done h => exact ⟨b,_,hA,h⟩
  | @step A p k hka hpk _ ih =>
    refine ih (b := fun l => if l = k then p else b l) ⟨?_,pivot_basis hA.2.1 hpk,?_⟩
    · simpa [Ne.symm hka] using hA.1
    · intro x hx
      exact pivot_represents (hA.2.2 x hx) hpk

theorem basis_selection {c : ι} {V : (ι → ℚ) → Prop} {b : κ → ι}
    {x : ι → ℚ} (hA : adapted a c V b A) (hx : V x)
    (hn : ∀ s : Finset ι, s.Nonempty → (∑ i ∈ s, x i) ≠ 0) :
    ∃ b' A', adapted a c V b' A' ∧ active A' a := by
  apply finish _ hA
  apply expose ⟨b a, by simp [hA.2.1]⟩
  intro s hs
  by_contra h
  have hz (j : κ) : (∑ i ∈ s, A i j) = 0 := by
    by_contra hh
    exact h ⟨j,hh⟩
  apply hn s hs
  have hr := hA.2.2 x hx
  calc
    _ = ∑ i ∈ s, ∑ j, A i j * x (b j) := sum_congr rfl (fun i _ => hr i)
    _ = 0 := by
      rw [sum_comm]
      apply sum_eq_zero
      intro j _
      rw [← sum_mul,hz,zero_mul]

#print axioms basis_selection
end Erasure.Basis
