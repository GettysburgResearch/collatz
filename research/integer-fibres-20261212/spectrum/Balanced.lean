import Translate
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.GCongr

/-! Exact intercept decoding, an individual monomial, and the two
counting injections used in BALANCED.md. All quantities are integers. -/

namespace Collatz.Balanced
open Boreal

def digit (b : Bool) : ℕ := if b then 1 else 0

def ones : List Bool → ℕ
  | [] => 0
  | b :: w => ones w + digit b

def intercept : List Bool → ℕ
  | [] => 0
  | b :: w => 3^(ones w)*digit b + 2*intercept w

def reads : List Bool → ℕ → Prop
  | [], _ => True
  | b :: w, x => x%2 = digit b ∧ reads w (T x)

theorem oddPow (k : ℕ) : ∃ a : ℕ, 3^k = 2*a+1 := by
  induction k with
  | zero => exact ⟨0,rfl⟩
  | succ k ih =>
    obtain ⟨a,ha⟩ := ih
    exact ⟨3*a+1, by rw [pow_succ, ha]; ring⟩

lemma step (x : ℕ) : 2*T x = 3^(x%2)*x+x%2 := by
  rcases Nat.mod_two_eq_zero_or_one x with h|h <;> rw [h] <;>
    simp only [pow_zero,pow_one,one_mul] <;> unfold T <;> split <;> omega

theorem decode (w : List Bool) (x y : ℕ) :
    2^w.length*y = 3^(ones w)*x+intercept w ↔
    reads w x ∧ T^[w.length] x = y := by
  induction w generalizing x with
  | nil => simp [reads,ones,intercept,eq_comm]
  | cons b w ih =>
    rw [List.length_cons,pow_succ,ones,pow_add,intercept,reads,
      Function.iterate_succ_apply]
    have eq (hb : x%2 = digit b) :
        3^ones w * 3^digit b * x + (3^ones w * digit b + 2*intercept w) =
        2*(3^ones w*T x+intercept w) := by
      rw [←hb]
      have z := congrArg (fun u => 3^ones w*u) (step x)
      linear_combination -z
    constructor
    · intro h
      have he : 2*(2^w.length*y) =
          3^ones w*(3^digit b*x+digit b)+2*intercept w := by
        linear_combination h
      obtain ⟨a,ha⟩ := oddPow (ones w)
      rw [ha,add_mul,mul_assoc 2 a,one_mul] at he
      have hb : x%2 = digit b := by
        cases b <;> simp only [digit, ite_true, Bool.false_eq_true, ite_false,
          pow_zero, pow_one, one_mul] at he ⊢ <;> omega
      rw [eq hb, mul_comm _ 2, mul_assoc] at h
      have hr := (ih (T x)).mp (Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) h)
      exact ⟨⟨hb,hr.1⟩,hr.2⟩
    · rintro ⟨⟨hb,hw⟩,he⟩
      rw [eq hb, mul_comm _ 2, mul_assoc, (ih (T x)).mpr ⟨hw,he⟩]

theorem matchCount (w : List Bool) (x : ℕ) (h : reads w x) :
    q x w.length = ones w := by
  induction w generalizing x with
  | nil => rfl
  | cons b w ih =>
    rw [reads] at h
    rw [List.length_cons, q, ones, ih (T x) h.2,h.1]

lemma monoBound (s x : ℕ) : 3^(q x s)*x ≤ 2^s*T^[s] x := by
  induction s generalizing x with
  | zero => simp [q]
  | succ s ih =>
    rw [q,pow_add,pow_succ,Function.iterate_succ_apply]
    calc
      _ ≤ 3^q (T x) s * (2*T x) := by rw [step,mul_assoc]; gcongr; omega
      _ = 2*(3^q (T x) s * T x) := by ring
      _ ≤ 2*(2^s * T^[s] (T x)) := Nat.mul_le_mul_left _ (ih _)
      _ = _ := by ring

/-- Cross-multiplied identity (4) for an odd letter followed by s digits. -/
theorem monomial (i s u : ℕ) (hu : u%2 = 1) :
    (2^i*3^q (T u) s)*(3*u+1)*(2^s*T^[s] (T u)) =
      (2^(i+1+s)*T^[s] (T u))*(3^q (T u) s*T u) ∧
    (2^i*3^q (T u) s)*(3*u+1) ≤ 2^(i+1+s)*T^[s] (T u) := by
  have e := step u
  rw [hu,pow_one] at e
  rw [←e,pow_add,pow_succ]
  constructor
  · ring
  · calc
      _ = 2^i*2*(3^q (T u) s*T u) := by ring
      _ ≤ 2^i*2*(2^s*T^[s] (T u)) := Nat.mul_le_mul_left _ (monoBound s _)
      _ = _ := by ring

/-- A class with a common effective count and state at s
contributes at most one initial grade at a prescribed count. -/
theorem layerInjective (k l x y s u : ℕ)
    (he : T^[s] x = T^[s] y) (hg : k+q x s = l+q y s)
    (hf : q x (s+u) = q y (s+u)) : k = l := by
  rw [q_add,q_add,he] at hf
  omega

/-- Different suffix lengths at fixed date give disjoint first-hit sets. -/
theorem disjoint (x b r j i k : ℕ)
    (hr : T^[r] x = b) (hj : T^[j] x = b)
    (fr : ∀ t < r, T^[t] x ≠ b) (fj : ∀ t < j, T^[t] x ≠ b)
    (hd : r+i = j+k) : i = k := by
  have : ¬ r < j := fun h => fj r h hr
  have : ¬ j < r := fun h => fr j h hj
  omega

#print axioms decode
#print axioms matchCount
#print axioms monomial
#print axioms layerInjective
#print axioms disjoint

end Collatz.Balanced
