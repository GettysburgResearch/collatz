import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Data.Int.ModEq

/-! Integer numerator version of the two-arm return construction. -/
namespace Exchange

def bit (x : ℤ) : ℕ := (x % 2).toNat
def step (d x : ℤ) : ℤ := if bit x = 0 then x / 2 else (3*x+d) / 2
def orbit (d x : ℤ) : ℕ → ℤ
  | 0 => x
  | n+1 => orbit d (step d x) n
def grade (d x : ℤ) : ℕ → ℕ
  | 0 => 0
  | n+1 => bit x + grade d (step d x) n

theorem scaled (d x h : ℤ) (hd : d % 2 = 1) (n : ℕ) :
    grade d (d*x + 2^n*h) n = grade 1 x n ∧
    orbit d (d*x + 2^n*h) n = d * orbit 1 x n + 3^grade 1 x n * h := by
  induction n generalizing x h with
  | zero => simp [grade, orbit]
  | succ n ih =>
    let y := d*x + 2^(n+1)*h
    have by' : bit y = bit x := by
      unfold bit y
      rw [pow_succ, mul_right_comm (2^n : ℤ), Int.add_emod, Int.mul_emod d, hd]
      simp
    have hstep : step d y = d * step 1 x + 2^n*(3^bit x*h) := by
      unfold step
      rw [by']
      split
      · next hx =>
        rw [hx, pow_zero]
        have hxx : x = 2*(x/2) := by unfold bit at hx; omega
        have e : y = 2*(d*(x/2)+2^n*(1*h)) := by
          unfold y
          linear_combination d*hxx
        omega
      · next hx =>
        have hb : bit x = 1 := by unfold bit at *; omega
        rw [hb, pow_one]
        have hxx : 3*x+1 = 2*((3*x+1)/2) := by unfold bit at hx; omega
        have e : 3*y+d = 2*(d*((3*x+1)/2)+2^n*(3*h)) := by
          unfold y
          linear_combination d*hxx
        omega
    have hrec := ih (step 1 x) (3^bit x*h)
    change grade d y (n+1) = _ ∧ orbit d y (n+1) = _
    simp only [grade, orbit, by', hstep, hrec.1, hrec.2, pow_add, true_and]
    ring

theorem exchange (n k : ℕ) (d x c : ℤ) (hd : d % 2 = 1)
    (hdet : d = 2^n - 3^k)
    (hx : grade 1 x n = k) (hy : grade 1 (x+c) n = k)
    (hs : orbit 1 x n = orbit 1 (x+c) n + c) :
    ∃ a : ℤ, orbit d a n = a+d*c ∧ orbit d (a+d*c) n = a ∧
      grade d a n = k ∧ grade d (a+d*c) n = k := by
  let h := orbit 1 x n - (x+c)
  let a := d*x + 2^n*h
  refine ⟨a, ?_⟩
  have e : a + d*c = d*(x+c) + 2^n*h := by unfold a; ring
  rw [e]
  have h1 := scaled d x h hd n
  have h2 := scaled d (x+c) h hd n
  unfold a
  rw [h1.1, h1.2, h2.1, h2.2, hx, hy]
  refine ⟨?_, ?_, rfl, rfl⟩ <;> unfold h <;> rw [hdet, hs] <;> ring

theorem unitLoops :
    (grade 1 2 2 = 1 ∧ grade 1 1 2 = 1 ∧ orbit 1 2 2 = orbit 1 1 2 + 1) ∧
    (grade 1 4 5 = 2 ∧ grade 1 3 5 = 2 ∧ orbit 1 4 5 = orbit 1 3 5 + 1) ∧
    (grade 1 1148 11 = 6 ∧ grade 1 1147 11 = 6 ∧
      orbit 1 1148 11 = orbit 1 1147 11 + 1) := by decide

#print axioms scaled
#print axioms exchange
#print axioms unitLoops

theorem sliding (q : ℕ → ℕ) (n k : ℕ)
    (hend : q 0 + q n = 2*k)
    (hstep : ∀ i < n, q (i+1) ≤ q i + 1 ∧ q i ≤ q (i+1) + 1) :
    ∃ i ≤ n, q i = k := by
  by_contra! hn
  have h : ∀ i ≤ n, (q 0 < k ∧ q i < k) ∨ (k < q 0 ∧ k < q i) := by
    intro i
    induction i with
    | zero =>
      intro hi
      specialize hn 0 hi
      omega
    | succ i ih =>
      intro hi
      specialize ih (by omega)
      specialize hn (i+1) hi
      specialize hstep i (by omega)
      omega
  specialize h n le_rfl
  omega

#print axioms sliding
end Exchange
