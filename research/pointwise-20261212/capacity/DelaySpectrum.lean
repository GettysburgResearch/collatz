import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Range
import Mathlib.Data.Finset.Image
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Equal odd counts on an interval constrain the additive displacement
to a union of thin bands. Count simultaneous constraints at disjoint
scales, paying at most one extra bit per constrained scale.
-/

namespace DelaySpectrum
open Finset

def T (x : ℕ) := if x % 2 = 0 then x/2 else (3*x+1)/2

def count (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | t+1 => count x t + T^[t] x % 2

theorem parities {x y t w : ℕ}
    (eq : ∀ j ≤ w, count x (t+j) = count y (t+j)) :
    ∀ j < w, T^[t+j] x % 2 = T^[t+j] y % 2 := by
  intro j hj
  have h₁ := eq j (by omega)
  have h₂ := eq (j+1) hj
  rw [← Nat.add_assoc, count, count, h₁] at h₂
  omega

lemma cancel_three {d k : ℤ} {w : ℕ} (h : 3*d = 2^w*k) :
    (2:ℤ)^w ∣ d := by
  induction w generalizing d with
  | zero => simp
  | succ w ih =>
    rw [pow_succ,mul_right_comm] at h
    have hd : 3*(d/2) = 2^w*k := by omega
    obtain ⟨q,hq⟩ := ih hd
    exact ⟨q,by rw [pow_succ,mul_right_comm,← hq]; omega⟩

theorem same_low {x y w : ℕ}
    (eq : ∀ j < w, T^[j] x % 2 = T^[j] y % 2) :
    (2:ℤ)^w ∣ (y:ℤ)-x := by
  induction w generalizing x y with
  | zero => simp
  | succ w ih =>
    have hxy := eq 0 (by omega)
    simp only [Function.iterate_zero_apply] at hxy
    obtain ⟨k,hk⟩ := ih (x:=T x) (y:=T y) (by
      intro j hj
      simpa only [Function.iterate_succ_apply] using eq (j+1) (by omega))
    rcases Nat.mod_two_eq_zero_or_one x with hx|hx
    · have hy : y%2=0 := by omega
      simp only [T, hx, hy, ite_true] at hk
      exact ⟨k, by rw [pow_succ, mul_right_comm, ← hk]; omega⟩
    · have hy : y%2=1 := by omega
      simp only [T, hx, hy, Nat.one_ne_zero, ite_false] at hk
      have hm : 3*((y:ℤ)-x) = 2^(w+1)*k := by
        rw [pow_succ, mul_right_comm, ← hk]; omega
      exact cancel_three hm

def err (x t : ℕ) : ℤ :=
    2^t * (T^[t] x:ℤ) - 3^(count x t) * (x:ℤ)

theorem grid {x h t w : ℕ}
    (eq : ∀ j ≤ w, count x (t+j) = count (x+h) (t+j)) :
    (2:ℤ)^(t+w) ∣ 3^(count x t) * (h:ℤ) + (err (x+h) t - err x t) := by
  have ha := parities eq
  obtain ⟨z,hz⟩ := same_low (x:=T^[t] x) (y:=T^[t] (x+h)) (w:=w) (by
    intro j hj
    have hh := ha j hj
    rw [add_comm t j, Function.iterate_add_apply, Function.iterate_add_apply] at hh
    exact hh)
  have hq := eq 0 (by omega)
  refine ⟨z, ?_⟩
  simp only [Nat.add_zero] at hq
  unfold err
  rw [← hq, pow_add, mul_assoc, ← hz, Nat.cast_add]
  ring

def Band (A B E : ℤ) (x : ℕ) : Prop :=
  ∃ k e : ℤ, -E ≤ e ∧ e ≤ E ∧ A*x+e = B*k

lemma narrow {A B E : ℤ} {x y L U : ℕ}
    (ha : 0 < A) (hb : 0 < B) (hu : 0 < U)
    (sep : A*U+2*E ≤ B) (thin : 2*E ≤ A*L)
    (bx : Band A B E x) (by' : Band A B E y)
    (hc : x/U=y/U) : x ≤ y+L := by
  obtain ⟨m,e,he,he',hx⟩ := bx
  obtain ⟨n,f,hf,hf',hy⟩ := by'
  have h₁ := Nat.lt_div_mul_add (a:=x) hu
  have h₂ := Nat.lt_div_mul_add (a:=y) hu
  have h₃ := Nat.div_mul_le_self x U
  have h₄ := Nat.div_mul_le_self y U
  rw [hc] at h₁ h₃
  have h₅ : (x:ℤ) < (y:ℤ)+U := by omega
  have h₆ : (y:ℤ) < (x:ℤ)+U := by omega
  have hmn : m=n := by
    rcases lt_trichotomy m n with h|h|h
    · have h' := mul_le_mul_of_nonneg_left (show m+1 ≤ n by omega) hb.le
      linarith [mul_lt_mul_of_pos_left h₆ ha]
    · exact h
    · have h' := mul_le_mul_of_nonneg_left (show n+1 ≤ m by omega) hb.le
      linarith [mul_lt_mul_of_pos_left h₅ ha]
  subst m
  by_contra! h
  have h' : (y:ℤ)+L < x := by omega
  linarith [mul_lt_mul_of_pos_left h' ha]

def boxes (S : Finset ℕ) (q : ℕ) := S.image (fun x => x / q)

lemma step {S : Finset ℕ} {L U c : ℕ} (hc : 0 < c)
    (localize : ∀ x ∈ S, ∀ y ∈ S, x/U=y/U → x/L < y/L+c) :
    (boxes S L).card ≤ (boxes S U).card * c := by
  classical
  let J := boxes S L
  have sub : ∀ k ∈ J, ∃ x ∈ S, x/L=k := fun k hk => mem_image.mp hk
  choose! rep hr hr' using sub
  rw [← card_range c, ← card_product]
  refine card_le_card_of_injOn (fun k => (rep k / U,k%c)) ?_ ?_
  · intro k hk
    exact mem_product.mpr ⟨mem_image.mpr ⟨_,hr k hk,rfl⟩,mem_range.mpr (Nat.mod_lt k hc)⟩
  · intro k hk j hj he
    have pair := Prod.mk.inj he
    have h₁ := localize _ (hr k hk) _ (hr j hj) pair.1
    have h₂ := localize _ (hr j hj) _ (hr k hk) pair.1.symm
    rw [hr' k hk, hr' j hj] at h₁ h₂
    have hh := pair.2
    have h₃ := Nat.div_add_mod k c
    have h₄ := Nat.div_add_mod j c
    rcases lt_trichotomy (k/c) (j/c) with h|h|h
    · have g := Nat.mul_le_mul_left c (show k/c+1 ≤ j/c by omega)
      rw [mul_add, mul_one] at g
      omega
    · rw [h] at h₃; omega
    · have g := Nat.mul_le_mul_left c (show j/c+1 ≤ k/c by omega)
      rw [mul_add, mul_one] at g
      omega

theorem two_children {S : Finset ℕ} {L U : ℕ} {A B E : ℤ}
    (ha : 0 < A) (hb : 0 < B) (hl : 0 < L) (hu : 0 < U)
    (sep : A*U+2*E ≤ B) (thin : 2*E ≤ A*L)
    (close : ∀ x ∈ S, Band A B E x) :
    (boxes S L).card ≤ (boxes S U).card * 2 := by
  apply step (by decide)
  intro x hx y hy he
  have bd := narrow ha hb hu sep thin (close x hx) (close y hy) he
  rw [Nat.div_lt_iff_lt_mul hl, add_mul]
  have g := Nat.lt_div_mul_add (a:=y) hl
  omega

theorem free {S : Finset ℕ} {L c : ℕ} (_hl : 0 < L) (hc : 0 < c) :
    (boxes S L).card ≤ (boxes S (L*c)).card * c := by
  apply step hc
  intro x hx y _ he
  rw [← Nat.div_div_eq_div_mul, ← Nat.div_div_eq_div_mul] at he
  have h := Nat.lt_div_mul_add (a:=x/L) hc
  rw [he] at h
  have g := Nat.div_mul_le_self (y/L) c
  omega

#print axioms grid
#print axioms two_children
#print axioms free
end DelaySpectrum
