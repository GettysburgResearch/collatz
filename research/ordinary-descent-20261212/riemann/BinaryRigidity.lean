import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! Algebra of finite affine paths and the iid-noise obstruction in
BINARY_RIGIDITY.md. The entropy argument and passage to stationary
path laws are written proofs. -/

namespace Collatz.BinaryRigidity

section Affine

variable {K : Type*} [Field K]

structure Step (K : Type*) [Field K] where
  slope : K
  offset : K
  nz : slope ≠ 0

def run : List (Step K) → K → K
  | [], x => x
  | h :: t, x => run t (h.slope * x + h.offset)

def gain : List (Step K) → K
  | [] => 1
  | h :: t => h.slope * gain t

def correction : List (Step K) → K
  | [] => 0
  | h :: t => (h.offset + correction t) / h.slope

theorem gain_ne_zero (w : List (Step K)) : gain w ≠ 0 := by
  induction w with
  | nil => exact one_ne_zero
  | cons h t ih => exact mul_ne_zero h.nz ih

theorem affine_formula (w : List (Step K)) (x : K) :
    run w x = gain w * (x + correction w) := by
  induction w generalizing x with
  | nil => simp [run, gain, correction]
  | cons h t ih =>
    rw [run, ih, gain, correction]
    have hn := h.nz
    field_simp
    ring

theorem gain_append (u v : List (Step K)) :
    gain (u ++ v) = gain u * gain v := by
  induction u with
  | nil => simp [gain]
  | cons h t ih => simp [gain, ih, mul_assoc]

theorem correction_append (u v : List (Step K)) :
    correction (u ++ v) = correction u + correction v / gain u := by
  induction u with
  | nil => simp [correction, gain]
  | cons h t ih =>
    rw [List.cons_append, correction, ih, correction, gain]
    have hn := h.nz
    have ht := gain_ne_zero t
    field_simp
    ring

theorem decode_suffix (u v : List (Step K)) (z : K) :
    gain u * (run (u ++ v) z / gain (u ++ v) - z - correction u) =
      correction v := by
  rw [affine_formula, mul_div_cancel_left₀ _ (gain_ne_zero _), correction_append]
  have hn := gain_ne_zero u
  field_simp
  ring

theorem split_translation (w : List (Step K)) (x z r : K) (hr : r ≠ 0) :
    run w x = (r * gain w) * ((x-z) / r) + run w z := by
  rw [affine_formula, affine_formula]
  field_simp
  ring

theorem chart_relation {a b c d x y : K} (hc : c ≠ 0)
    (h : c * y - d = (c*a)*x - (c*b+d)) : y = a*x-b := by
  apply mul_left_cancel₀ hc
  rw [← sub_add_cancel (c*y) d, h]
  ring

end Affine

def T (x : ℕ) : ℕ := if x % 2 = 1 then (3*x+1)/2 else x/2

def word : ℕ → List ℕ → List ℕ
  | _, [] => []
  | x, h :: t => x % 2 :: word (T x + h) t

def endpoint : ℕ → List ℕ → ℕ
  | x, [] => x
  | x, h :: t => endpoint (T x + h) t

def oddCount (x : ℕ) (w : List ℕ) := (word x w).sum

theorem translate_source (x z : ℕ) (w : List ℕ) :
    word (x + 2^w.length * z) w = word x w ∧
    endpoint (x + 2^w.length * z) w =
      endpoint x w + 3^(oddCount x w) * z := by
  induction w generalizing x z with
  | nil => simp [endpoint, word, oddCount]
  | cons h t ih =>
    let y := x + 2^(h :: t).length * z
    have he : y = x + 2 * (2^t.length * z) := by
      simp only [y, List.length_cons, pow_succ']
      ring
    have hd : y % 2 = x % 2 := by omega
    have ht : T y + h = (T x + h) + 2^t.length * (3^(x%2) * z) := by
      unfold T
      rw [hd]
      by_cases ho : x % 2 = 1
      · rw [ite_eq_left ho, ite_eq_left ho, ho, pow_one, Nat.mul_left_comm (2^t.length)]
        omega
      · rw [ite_eq_right ho, ite_eq_right ho, show x % 2 = 0 by omega, pow_zero, one_mul]
        omega
    obtain ⟨hw,hv⟩ := ih (T x + h) (3^(x%2) * z)
    change word y (h :: t) = _ ∧ endpoint y (h :: t) = _
    rw [word, word, hd, ht, hw, endpoint, ht, hv, endpoint]
    refine ⟨rfl,?_⟩
    unfold oddCount
    rw [word, List.sum_cons, pow_add]
    ring

def correctionNumerator : ℕ → List ℕ → ℕ
  | _, [] => 0
  | x, h :: t =>
      (x % 2 + 2*h) * 3^(oddCount (T x + h) t) + 2 * correctionNumerator (T x + h) t

theorem noise_formula (x : ℕ) (w : List ℕ) :
    2^w.length * endpoint x w = 3^(oddCount x w) * x + correctionNumerator x w := by
  induction w generalizing x with
  | nil => simp [endpoint, oddCount, word, correctionNumerator]
  | cons h t ih =>
    have hx : 2 * (T x + h) = 3^(x%2)*x + (x%2 + 2*h) := by
      unfold T
      by_cases he : x % 2 = 1
      · rw [ite_eq_left he, he, pow_one]; omega
      · rw [ite_eq_right he, show x % 2 = 0 by omega, pow_zero, one_mul]; omega
    have hc : oddCount x (h :: t) = x%2 + oddCount (T x+h) t := by
      simp [oddCount, word]
    rw [List.length_cons, pow_succ', mul_assoc, endpoint, ih, hc, pow_add,
        correctionNumerator]
    rw [mul_add, Nat.mul_left_comm 2 (3 ^ oddCount (T x + h) t), hx]
    ring

theorem forced_even (x u v n : ℕ) (hu : u % 2 = 0) (hv : v % 2 = 1) :
    ∃ w : List ℕ, w.length = n+1 ∧ (∀ b ∈ w, b = u ∨ b = v) ∧
      oddCount x w = x%2 ∧ 2^(n+1)*v ≤ correctionNumerator x w := by
  induction n generalizing x with
  | zero =>
    refine ⟨[v], rfl, ?_, ?_, ?_⟩
    · simp
    · simp [oddCount, word]
    · simp [correctionNumerator, oddCount, word]
  | succ n ih =>
    let h := if T x % 2 = 0 then u else v
    have hh : h = u ∨ h = v := by unfold h; split <;> simp
    have he : (T x + h)%2 = 0 := by unfold h; split <;> omega
    obtain ⟨w,hw,hb,hc,hv'⟩ := ih (T x + h)
    refine ⟨h :: w,by simp [hw],?_,?_,?_⟩
    · intro b hd
      rcases List.mem_cons.mp hd with hd | hd
      · exact hd.symm ▸ hh
      · exact hb b hd
    · unfold oddCount at *
      rw [word, List.sum_cons, hc, he, Nat.add_zero]
    · rw [correctionNumerator, pow_succ' 2 (n+1), mul_assoc]
      exact Nat.le_trans (Nat.mul_le_mul_left 2 hv') (Nat.le_add_left _ _)

#print axioms affine_formula
#print axioms decode_suffix
#print axioms split_translation
#print axioms chart_relation
#print axioms translate_source
#print axioms noise_formula
#print axioms forced_even

end Collatz.BinaryRigidity
