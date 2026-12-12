import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Arithmetic and overlap counting for DYNAMICS_REACH.md.
Words in this file are in chronological order.
-/

namespace DynamicsReach

def T (x : ℕ) : ℕ := if x%2 = 0 then x/2 else (3*x+1)/2

def grade : List Bool → ℕ
  | [] => 0
  | false :: w => grade w
  | true :: w => grade w + 1

def offset : List Bool → ℕ
  | [] => 0
  | false :: w => 2 * offset w
  | true :: w => 3^(grade w) + 2 * offset w

def num (x : ℕ) (w : List Bool) : ℕ := 3^(grade w)*x + offset w

def bit (x : ℕ) : Bool := decide (x%2 = 1)

theorem correct (x : ℕ) (w : List Bool) :
    num x (bit x :: w) = 2 * num (T x) w := by
  by_cases h : x%2 = 0
  · have hx : x = 2*(x/2) := by omega
    simp [bit, h, num, grade, offset, T]
    nlinarith [congrArg (fun z => 3^(grade w)*z) hx]
  · have ho : x%2 = 1 := by omega
    have hx : 3*x+1 = 2*((3*x+1)/2) := by omega
    simp [bit, ho, num, grade, offset, T, pow_succ]
    nlinarith [congrArg (fun z => 3^(grade w)*z) hx]

theorem mismatch (x : ℕ) (b : Bool) (w : List Bool) (h : b ≠ bit x) :
    num x (b :: w) % 2 = 1 := by
  have hp : 3^(grade w)%2 = 1 := by rw [Nat.pow_mod]; simp
  cases b <;> simp [bit] at h
  · simp [num, grade, offset, Nat.add_mod, Nat.mul_mod, hp, h]
  · have ho : x%2 = 0 := by omega
    simp [num, grade, offset, Nat.add_mod, Nat.mul_mod, hp, ho]

theorem offset_inj (u v : List Bool) (l : u.length = v.length)
    (g : grade u = grade v) (e : offset u = offset v) : u = v := by
  induction u generalizing v with
  | nil => cases v <;> simp_all
  | cons b w ih =>
    cases v with
    | nil => simp at l
    | cons c z =>
      have hp : 3^(grade w)%2 = 1 := by rw [Nat.pow_mod]; simp
      have hq : 3^(grade z)%2 = 1 := by rw [Nat.pow_mod]; simp
      have ll : w.length = z.length := by simpa using l
      cases b <;> cases c <;> simp only [offset, grade] at e g
      · exact congrArg (List.cons false) (ih z ll g (by omega))
      · omega
      · omega
      · -- The first odd term has the grade of the remaining suffix.
        have gg : grade w = grade z := Nat.add_right_cancel g
        rw [gg] at e
        exact congrArg (List.cons true) (ih z ll gg (by omega))

theorem grade_inj (x : ℕ) (u v : List Bool) (l : u.length = v.length)
    (g : grade u = grade v) (e : num x u = num x v) : u = v := by
  unfold num at e
  rw [g] at e
  exact offset_inj u v l g (Nat.add_left_cancel e)

theorem peel (x d : ℕ) (u : List Bool) (l : d ≤ u.length)
    (h : 2^d ∣ num x u) :
    ∃ w : List Bool, u.length = d + w.length ∧
          num x u = 2^d * num (T^[d] x) w := by
  induction d generalizing x u with
  | zero => exact ⟨u, by simp, by simp⟩
  | succ d ih =>
    cases u with
    | nil => simp at l
    | cons b z =>
      have hb : b = bit x := by
        by_contra bad
        have hh : 2 ∣ num x (b :: z) := (dvd_pow_self _ (by omega)).trans h
        have := Nat.mod_eq_zero_of_dvd hh
        have := mismatch x b z bad
        omega
      subst b
      rw [correct, pow_succ'] at h
      obtain ⟨w, hw, hn⟩ := ih (T x) z (by simpa using l)
        (Nat.dvd_of_mul_dvd_mul_left (by decide : 0 < 2) h)
      refine ⟨w, by simp; omega, ?_⟩
      rw [correct, hn, pow_succ', mul_assoc, Function.iterate_succ_apply]

open Finset

theorem coverage {α β : Type} [DecidableEq β]
    (I : Finset α) (A : α → Finset β) (L H : ℕ)
    (lower : ∀ i ∈ I, L ≤ (A i).card)
    (upper : ∀ y ∈ I.biUnion A, (I.filter (fun i => y ∈ A i)).card ≤ H) :
    I.card * L ≤ (I.biUnion A).card * H := by
  calc
    I.card * L = ∑ _i ∈ I, L := by simp
    _ ≤ ∑ i ∈ I, ∑ y ∈ I.biUnion A, if y ∈ A i then 1 else 0 := by
      refine sum_le_sum fun i hi => ?_
      have hsub : ((I.biUnion A).filter fun y => y ∈ A i) = A i := by
        ext y
        simp only [mem_filter, and_iff_right_iff_imp]
        exact fun hy => mem_biUnion.mpr ⟨i, hi, hy⟩
      rw [← sum_filter, hsub]
      simpa using lower i hi
    _ = ∑ y ∈ I.biUnion A, ∑ i ∈ I, if y ∈ A i then 1 else 0 := sum_comm
    _ ≤ ∑ _y ∈ I.biUnion A, H := by
      refine sum_le_sum fun y hy => ?_
      simpa [← sum_filter] using upper y hy
    _ = _ := by simp

#print axioms correct
#print axioms mismatch
#print axioms grade_inj
#print axioms peel
#print axioms coverage

end DynamicsReach
