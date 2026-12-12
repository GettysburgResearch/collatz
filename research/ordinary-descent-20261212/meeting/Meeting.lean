import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Arithmetic for the first meeting with a smaller orbit.
The visitor date is unbounded. The final clock lemma supplies an
explicit visitor with one odd step. No asymptotics are used here. -/
namespace OrdinaryDescent.Meeting

def step (x : ℕ) := if x % 2 = 0 then x/2 else (3*x+1)/2

def val (x : ℕ) : ℕ → ℕ
  | 0 => x
  | t+1 => step (val x t)

def grade (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | t+1 => grade x t + val x t % 2

def offset (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | t+1 => 3^(val x t % 2)*offset x t + 2^t*(val x t % 2)

theorem pos {x : ℕ} (hx : 0 < x) (t : ℕ) : 0 < val x t := by
  induction t with
  | zero => exact hx
  | succ t ih =>
    rw [val, step]
    split <;> omega

theorem join (x s t : ℕ) : val x (s+t) = val (val x s) t := by
  induction t with
  | zero => rfl
  | succ t ih => exact congrArg step ih

theorem join_grade (x s t : ℕ) :
    grade x (s+t) = grade x s + grade (val x s) t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    change grade x (s+t) + val x (s+t) % 2 = grade x s + (grade (val x s) t + val (val x s) t % 2)
    rw [ih, join, Nat.add_assoc]

theorem step_num (x : ℕ) :
    2*step x = 3^(x%2)*x + x%2 := by
  unfold step
  split
  · next h => simp [h]; omega
  · next h =>
    rw [show x%2 = 1 by omega, pow_one]
    omega

theorem affine (x t : ℕ) :
    2^t * val x t = 3^grade x t * x + offset x t := by
  induction t with
  | zero => simp [val, offset, grade]
  | succ t ih =>
    rw [val, grade, offset, pow_succ, mul_assoc, step_num, pow_add]
    calc
      _ = 3^(val x t%2)*(2^t*val x t) + 2^t*(val x t%2) := by ring
      _ = _ := by rw [ih]; ring

theorem source_bound {x y t : ℕ} (h : val x t = y) :
    3^grade x t * x ≤ 2^t * y := by
  rw [← h, affine]
  omega

theorem zero_grade {x t : ℕ} (h : grade x t = 0) : 2^t * val x t = x := by
  induction t with
  | zero => simp [val]
  | succ t ih =>
    rw [grade] at h
    rw [pow_succ, val, mul_assoc, step_num,
        show val x t%2 = 0 by omega, pow_zero, one_mul, add_zero]
    exact ih (by omega)

theorem same_time_le {x i j : ℕ}
    (hx : 0 < x) (hij : i ≤ j) (he : val x i = val x j)
    (hg : grade x i = grade x j) : i = j := by
  obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le hij
  rw [join_grade] at hg
  rw [join] at he
  have h := zero_grade (show grade (val x i) l = 0 by omega)
  rw [← he] at h
  have hs : 2^l = 1 :=
    Nat.eq_of_mul_eq_mul_right (pos hx i) (h.trans (one_mul _).symm)
  cases l with
  | zero => rfl
  | succ k => rw [pow_succ] at hs; omega

/-- In TERMINAL (4), two different visits with the same input
and the same number of odd steps cannot share the root. -/
theorem same_time {x i j : ℕ} (hx : 0 < x) (he : val x i = val x j)
    (hg : grade x i = grade x j) : i = j := by
  rcases Nat.le_total i j with h | h
  · exact same_time_le hx h he hg
  · exact (same_time_le hx h he.symm hg.symm).symm

/-- At equal length and count the larger offset is precisely
the smaller positive starting integer. -/
theorem tie {x y t : ℕ} (he : val x t = val y t)
    (hg : grade x t = grade y t) :
    x < y ↔ offset y t < offset x t := by
  have eq := affine x t
  rw [he, affine, hg] at eq
  have hu : 0 < 3 ^ grade y t := by positivity
  rw [← Nat.mul_lt_mul_left hu]
  omega

def hit (x i : ℕ) := ∃ w j, 0 < w ∧ w < x ∧ val w j = val x i
def survives (x n : ℕ) := ∀ i ≤ n, ¬ hit x i

theorem persists {x i n : ℕ} (h : hit x i) (hi : i ≤ n) : hit x n := by
  obtain ⟨w,j,hp,hl,he⟩ := h
  refine ⟨w,j+(n-i),hp,hl,?_⟩
  rw [join, he, ← join, Nat.add_sub_of_le hi]

theorem end_test {x n : ℕ} : survives x n ↔ ¬ hit x n := by
  constructor
  · exact fun h => h n le_rfl
  · exact fun h i hi hv => h (persists hv hi)

theorem sibling {y x : ℕ} (hy : 0 < y) (he : y%2 = 0)
    (hr : y%3 = 1) (hlt : y < 3*x) :
    ∃ w, 0 < w ∧ w < x ∧ w%2 = 1 ∧ step w = step y := by
  let w := (y-1)/3
  have hw : 3*w+1 = y := by unfold w; omega
  have ho : w%2 = 1 := by omega
  refine ⟨w, by omega, by omega, ho, ?_⟩
  simp [step, he, ho, hw]

theorem exact_next {x n : ℕ} (hx : 0 < x) (hs : survives x n)
    (he : val x n%2 = 0) (hr : val x n%3 = 1)
    (hlt : val x n < 3*x) :
    hit x (n+1) ∧ (∀ j < n+1, ¬ hit x j) := by
  obtain ⟨w,hp,hw,_,heq⟩ := sibling (pos hx n) he hr hlt
  exact ⟨⟨w,1,hp,hw,heq⟩, fun j hj => hs j (by omega)⟩

#print axioms affine
#print axioms source_bound
#print axioms same_time
#print axioms tie
#print axioms end_test
#print axioms sibling
#print axioms exact_next
end OrdinaryDescent.Meeting
