import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Exact weighted letter counts and exponent margins in FREE_LETTERS. -/
namespace Collatz.FreeLetters

open Finset

def Words : List ℕ → Type
  | [] => Unit
  | a :: l => Fin (a*(a-1)+1) × Words l

instance instFT : (l : List ℕ) → Fintype (Words l)
  | [] => inferInstanceAs (Fintype Unit)
  | a :: l =>
    letI := instFT l
    inferInstanceAs (Fintype (Fin (a*(a-1)+1) × Words l))

/-- A zero letter difference leaves all a options available. Every
nonzero difference in our alphabets determines both symbols. -/
def freedom : (l : List ℕ) → Words l → ℕ
  | [], _ => 1
  | a :: l, w =>
    let p : Fin (a*(a-1)+1) × Words l := w
    (if p.1 = 0 then a else 1) * freedom l p.2

theorem full_count (l : List ℕ) :
    (∑ w : Words l, freedom l w ^ 5) = (l.map (fun a => a^5+a*(a-1))).prod := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    change (∑ w : Fin (a*(a-1)+1) × Words l,
        ((if w.1 = 0 then a else 1) * freedom l w.2)^5) = _
    rw [Fintype.sum_prod_type]
    simp only [mul_pow, List.map_cons, List.prod_cons]
    rw [Fin.sum_univ_succ]
    simp
    rw [← mul_sum, ih, add_mul]

theorem large_count (l : List ℕ) (x : ℕ) :
    (univ.filter (fun w : Words l => x ≤ freedom l w)).card * x^5 ≤
      (l.map (fun a => a^5+a*(a-1))).prod := by
  let t := univ.filter (fun w : Words l => x ≤ freedom l w)
  have h : (∑ _w ∈ t, x^5) ≤ ∑ w ∈ t, freedom l w ^ 5 :=
    sum_le_sum fun w hw => Nat.pow_le_pow_left (mem_filter.mp hw).2 _
  have h' : (∑ w ∈ t, freedom l w ^ 5) ≤ ∑ w, freedom l w ^ 5 :=
    sum_le_sum_of_subset (subset_univ _)
  rw [full_count] at h'
  simpa [t] using h.trans h'

def Tri (x y : ℤ) : Prop := 1 ≤ x ∧ x ≤ y ∧ y ≤ 2

theorem unique_nonzero (a b c d i j k l : ℤ)
    (h1 : Tri a b) (h2 : Tri c d) (h3 : Tri i j) (h4 : Tri k l)
    (h5 : a-c=i-k) (h6 : b-d=j-l) (hne : a ≠ c ∨ b ≠ d) :
    a=i ∧ b=j ∧ c=k ∧ d=l := by
  unfold Tri at *
  omega

theorem constants :
    2^15849 < (3:ℕ)^10000 ∧ (3:ℕ)^10000 < 2^15850 ∧
    (17:ℕ)^80 < 2^7 * 16^80 ∧ (83:ℕ)^625 < 2^22 * 81^625 ∧
    1700*10000+4151*15850 < 5224*15849 ∧
    1700*9*10000+4151*10*15850 < 6*8528*15849 ∧
    5*(5224-4985)*15849 + 1700*875 + 4151*352 < 1382*15849 := by
  decide +kernel

theorem margins (a : ℚ) (h : 1/3 ≤ a) (ha : a ≤ 2/5) :
    2*a - (58/100)*(5224/10000) - (42/100)*(8528/10000) - 3/1000 >
       24/10000 ∧
    2*a - (58/100)*(5224/10000) - 21/10000 - 1382/10000 >
       2*a/3 + 1/1000 ∧
    2*a - (58/100)*(5224/10000) - 21/10000 - 1382/10000 >
       3*a-1 + 1/1000 ∧
    a - (58/100)*(5224/10000) - 11/10000 > 28/1000 := by
  constructor
  · linarith
  constructor
  · linarith
  constructor <;> linarith

#print axioms full_count
#print axioms large_count
#print axioms unique_nonzero
#print axioms constants
#print axioms margins

end Collatz.FreeLetters
