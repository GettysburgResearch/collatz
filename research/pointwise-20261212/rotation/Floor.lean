import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
An endpoint of a measured interval has a sparse set of low residues if
it has a sufficiently long high continuation. No upper bound is needed
on the intervening iterates.
-/

namespace OddRotation.Floor
open Finset

def T (x : ℕ) := if x % 2 = 0 then x/2 else (3*x+1)/2

def q : ℕ → ℕ → ℕ
  | 0, _ => 0
  | n+1, x => (if x % 2 = 0 then 0 else 1) + q n (T x)

def last : ℕ → ℕ → ℕ
  | 0, x => x
  | n+1, x => last n (T x)

theorem even_step {x : ℕ} (e : x%2 = 0) : 2 * T x = x := by
  unfold T
  rw [ite_eq_left e]
  omega

theorem odd_step {x : ℕ} (e : x%2 ≠ 0) : 2 * T x = 3*x+1 := by
  unfold T
  rw [ite_eq_right e]
  omega

theorem affine (n x : ℕ) : 2^n * last n x + 2^n ≤ 3^(q n x)*x + 3^n := by
  induction n generalizing x with
  | zero => simp [last,q]
  | succ n ih =>
    have small : 3^q n (T x) ≤ 3^n := by
      apply Nat.pow_le_pow_right (by decide)
      suffices h : ∀ m y, q m y ≤ m from h n (T x)
      intro m
      induction m with
      | zero => simp [q]
      | succ m hi =>
        intro y
        specialize hi (T y)
        rw [q]
        split <;> omega
    specialize ih (T x)
    rw [last, q, pow_succ 2, pow_succ 3, pow_add]
    split
    next h =>
      have a := congrArg (fun y => 3^q n (T x) * y) (even_step h)
      rw [pow_zero]
      linarith only [ih,a,Nat.zero_le (3^n)]
    next h =>
      have a := congrArg (fun y => 3^q n (T x) * y) (odd_step h)
      rw [pow_one]
      nlinarith

/-- Distinct starts from the same branch stay distinct one level down. -/
theorem lift {n x y : ℕ} (par : x % 2 = 0 ↔ y % 2 = 0)
    (h : T x ≡ T y [MOD 2^n]) : x ≡ y [MOD 2^(n+1)] := by
  have h2 := h.mul_left' 2
  rw [← pow_succ'] at h2
  by_cases e : x % 2 = 0
  · rwa [even_step e, even_step (par.mp e)] at h2
  · rw [odd_step e, odd_step (mt par.mpr e)] at h2
    have cop : Nat.Coprime (2^(n+1)) 3 := Nat.Coprime.pow_left _ (by decide)
    exact Nat.ModEq.cancel_left_of_coprime cop (Nat.ModEq.add_right_cancel
      (Nat.ModEq.refl 1) h2)

def Separate (n : ℕ) (s : Finset ℕ) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, x ≡ y [MOD 2^n] → x = y

theorem moment (n : ℕ) (s : Finset ℕ) (hs : Separate n s) :
    ∑ x ∈ s, 2^q n x ≤ 3^n := by
  induction n generalizing s with
  | zero =>
    have hc : s.card ≤ 1 := card_le_one.mpr (fun x hx y hy =>
      hs x hx y hy (by simp [Nat.ModEq,Nat.mod_one]))
    simpa [q] using hc
  | succ n ih =>
    have part (a : Finset ℕ) (sub : a ⊆ s)
        (same : ∀ x ∈ a, ∀ y ∈ a, x%2 = 0 ↔ y%2 = 0) :
        ∑ x ∈ a, 2 ^ q n (T x) ≤ 3^n := by
      have sep : Separate n (a.image T) := by
        intro u hu v hv e
        obtain ⟨x,hx,rfl⟩ := mem_image.mp hu
        obtain ⟨y,hy,rfl⟩ := mem_image.mp hv
        exact congrArg T (hs x (sub hx) y (sub hy) (lift (same x hx y hy) e))
      have inj : Set.InjOn T ↑a := by
        intro x hx y hy eq
        apply hs x (sub hx) y (sub hy)
        apply lift (same x hx y hy)
        rw [eq]
      have bd := ih _ sep
      rw [sum_image inj] at bd
      exact bd
    let A := s.filter (fun x => x%2 = 0)
    let B := s.filter (fun x => ¬ x%2 = 0)
    have even : ∑ x ∈ A, 2 ^ q (n+1) x ≤ 3^n := by
      have p := part A (filter_subset _ _) (by simp [A]; grind)
      apply le_trans _ p
      apply sum_le_sum
      intro x hx
      simp [q,(mem_filter.mp hx).2]
    have odd : ∑ x ∈ B, 2 ^ q (n+1) x ≤ 2*3^n := by
      have p := part B (filter_subset _ _) (by simp [B]; grind)
      apply le_trans _ (Nat.mul_le_mul_left 2 p)
      rw [mul_sum]
      apply sum_le_sum
      intro x hx
      simp [q,(mem_filter.mp hx).2,pow_add]
    have eq : (∑ x ∈ A, 2 ^ q (n+1) x) + (∑ x ∈ B, 2 ^ q (n+1) x) =
        ∑ x ∈ s, 2 ^ q (n+1) x :=
      sum_filter_add_sum_filter_not _ (fun x => x%2 = 0) _
    rw [pow_succ]
    omega


/-- Choose one representative in [1,GS] for each realized residue.
The continuation at time t must be at least S. -/
theorem sparse (s : Finset ℕ) (t r S G : ℕ)
    (hs : Separate t s) (positive : S > 0)
    (ceiling : ∀ x ∈ s, x ≤ G*S)
    (floor : ∀ x ∈ s, S ≤ last t x)
    (carry : 2*3^t ≤ 2^t*S) (slack : 2*G*3^r ≤ 2^t) :
    s.card * 2^r ≤ 3^t := by
  have qbd (x : ℕ) (hx : x ∈ s) : r ≤ q t x := by
    have hin := Nat.mul_le_mul_left (2^t) (floor x hx)
    have hout := Nat.mul_le_mul_left (3^q t x) (ceiling x hx)
    have p := Nat.mul_le_mul_right S slack
    have hh : 2*G*S*3^r ≤ 2*G*S*3^(q t x) := by
      linarith only [hin,hout,p,affine t x,carry,Nat.zero_le (2^t)]
    have hG : 0 < G := by
      by_contra! h
      have h0 : G = 0 := Nat.eq_zero_of_le_zero h
      rw [h0] at hout
      have hpos := Nat.mul_pos (Nat.pow_pos (show 0 < 2 by decide) (n:=t)) positive
      linarith only [hin,hout,affine t x,carry,hpos,Nat.zero_le (2^t)]
    exact (Nat.pow_le_pow_iff_right (by decide : 1 < 3)).mp
      (Nat.le_of_mul_le_mul_left hh (Nat.mul_pos (Nat.mul_pos (by decide) hG) positive))
  have h : ∑ _x ∈ s, 2^r ≤ ∑ x ∈ s, 2^q t x :=
    sum_le_sum fun x hx => Nat.pow_le_pow_right (by decide) (qbd x hx)
  simpa using h.trans (moment t s hs)

theorem margins : (3:ℕ)^5 < 2^8 ∧ 3^41 < 2^65 ∧ 65*500 < 793*41 ∧ 32*961 < 31*1000 := by
  decide

end OddRotation.Floor
#print axioms OddRotation.Floor.affine
#print axioms OddRotation.Floor.moment
#print axioms OddRotation.Floor.sparse
#print axioms OddRotation.Floor.margins
