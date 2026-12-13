import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite potential estimates for binary words on the ordinary shortcut map.
The final theorem instantiates the six-bit test entirely in Lean.
-/

namespace IntegralOrbits.LowBand

def step (x : ℕ) : ℕ := if x % 2 = 0 then x / 2 else (3*x+1) / 2

def visits (f : ℕ → ℕ) (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => f x + visits f (step x) n

def grade (x : ℕ) := visits (fun y => y % 2) x

def high (x : ℕ) : ℕ → Prop
  | 0 => 128 ≤ x
  | n + 1 => 128 ≤ x ∧ high (step x) n

theorem parity_growth (x n : ℕ) (hx : high x n) :
    2^(n+7*grade x n) ≤ 385^grade x n * x := by
  induction n generalizing x with
  | zero =>
    simp only [high] at hx
    simp only [grade, visits, Nat.mul_zero, Nat.add_zero, Nat.pow_zero, Nat.one_mul]
    omega
  | succ n ih =>
    simp only [high] at hx
    have h := ih (step x) hx.2
    have key : 2^(1+7*(x%2)) * step x ≤ 385^(x%2) * x := by
      have hr := hx.1
      by_cases h0 : x % 2 = 0
      · rw [step, ite_eq_left h0, h0]
        omega
      · have h1 : x % 2 = 1 := by omega
        rw [step, ite_eq_right h0, h1]
        omega
    have ge : grade x (n+1) = x%2 + grade (step x) n := rfl
    rw [ge]
    let q := grade (step x) n
    have en : n+1+7*(x%2+q) = 1+7*(x%2)+(n+7*q) := by omega
    change 2^(n+1+7*(x%2+q)) ≤ 385^(x%2+q)*x
    rw [en, Nat.pow_add 2, Nat.pow_add 385]
    calc
      _ ≤ 2^(1+7*(x%2)) * (385^q * step x) := Nat.mul_le_mul_left _ h
      _ = 385^q * (2^(1+7*(x%2)) * step x) := by ring
      _ ≤ 385^q * (385^(x%2) * x) := Nat.mul_le_mul_left _ key
      _ = _ := by ring

set_option exponentiation.threshold 2000 in
set_option maxRecDepth 4000 in
theorem high_grade (x n h : ℕ) (hx : high x n) (hh : x ≤ 2^h) :
    161 * n ≤ 256 * grade x n + 161 * h := by
  let q := grade x n
  have hb : 385^161 < 2^1383 := by decide
  have hu : 2^(n+7*q) ≤ 385^q * 2^h :=
    (parity_growth x n hx).trans (Nat.mul_le_mul_left _ hh)
  have hv : 2^((n+7*q)*161) ≤ 2^(1383*q+h*161) := by
    rw [Nat.pow_mul 2]
    refine (Nat.pow_le_pow_left hu 161).trans ?_
    rw [Nat.mul_pow, ←Nat.pow_mul, Nat.mul_comm q, Nat.pow_mul 385,
        Nat.pow_add, Nat.pow_mul 2 1383, Nat.pow_mul 2 h]
    exact Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hb.le q)
  by_contra bad
  have e : 1383*q+h*161 < (n+7*q)*161 := by unfold q; omega
  exact (Nat.not_lt.mpr hv) (Nat.pow_lt_pow_right (by decide : 1 < 2) e)

theorem step_mod (x m : ℕ) : step (x%(2*m)) % m = step x % m := by
  have h : (3*(x%(2*m))+1)%(2*m) = (3*x+1)%(2*m) := by
    rw [Nat.add_mod, Nat.mul_mod, Nat.mod_mod]
    rw [Nat.add_mod (3*x), Nat.mul_mod 3 x]
  unfold step
  rw [Nat.mod_mul_right_mod]
  split
  · rw [Nat.mod_mul_right_div_self]
    exact Nat.mod_mod _ _
  · rw [← Nat.mod_mul_right_div_self (3*(x%(2*m))+1) 2 m,
        h, Nat.mod_mul_right_div_self]

def row (m k : ℕ) (test p : ℕ → ℕ) (x : ℕ) : Prop :=
  8*(x%2) + p (step x % m) ≤ 5 + p (x % m) + k * test (x % m)

theorem row_lift {m k : ℕ} {test p : ℕ → ℕ}
    (hm : 0 < m) (rows : ∀ y : Fin (2*m), row m k test p y.val)
    (x : ℕ) : row m k test p x := by
  have h := rows ⟨x%(2*m), Nat.mod_lt _ (by omega)⟩
  simp only [row, step_mod, Nat.mod_mul_right_mod, Nat.mod_mul_left_mod] at h
  exact h

theorem toll {m k : ℕ} {test p : ℕ → ℕ}
    (hm : 0 < m) (rows : ∀ y : Fin (2*m), row m k test p y.val)
    (x n : ℕ) :
    8 * grade x n ≤ 5*n + p (x%m) + k * visits (fun z => test (z%m)) x n := by
  induction n generalizing x with
  | zero =>
    simp only [grade, visits, Nat.mul_zero]
    omega
  | succ n ih =>
    have h := row_lift hm rows x
    unfold row at h
    specialize ih (step x)
    have ge : grade x (n+1) = x%2 + grade (step x) n := rfl
    rw [ge, visits, Nat.mul_add k]
    omega

theorem count {m k : ℕ} {test p : ℕ → ℕ}
    (hm : 0 < m) (rows : ∀ y : Fin (2*m), row m k test p y.val)
    (x n h : ℕ) (hx : high x n) (hh : x ≤ 2^h) :
    n ≤ 161*h + 32*p (x%m) + 32*k * visits (fun z => test (z%m)) x n := by
  have l := high_grade x n h hx hh
  have u := toll hm rows x n
  rw [Nat.mul_assoc 32 k]
  omega

def three (x : ℕ) : ℕ :=
  if x%2=1 ∧ (x%8=7 ∨ x/2%8=7 ∨ x/4%8=7 ∨ x/8%8=7) then 1 else 0


instance (m k : ℕ) (test p : ℕ → ℕ) (x : ℕ) : Decidable (row m k test p x) :=
  inferInstanceAs (Decidable (_ ≤ _ : Prop))

def thin (x : ℕ) : ℕ :=
  if x = 7 ∨ x = 15 ∨ x = 39 ∨ x = 57 ∨ x = 63 then 1 else 0

def p0 : ℕ → ℕ
  | 6 | 38 | 62 => 1
  | 18 => 2
  | 1 | 5 | 13 | 17 | 21 | 22 | 29 | 37 | 45 | 47 | 49 | 53 | 61 => 3
  | 25 | 41 | 46 => 4
  | 33 | 54 => 5
  | 3 | 11 | 19 | 31 | 35 | 51 => 6
  | 9 | 59 => 7
  | 43 => 8
  | 23 | 55 => 9
  | 27 => 10
  | _ => 0

def p1 : ℕ → ℕ
  | 2 | 5 | 6 | 9 | 13 | 17 | 19 | 21 | 37 | 38 | 41 | 44 | 45 | 49 | 50 | 53 | 54 => 1
  | 1 | 3 | 11 | 22 | 25 | 27 | 33 | 35 | 51 => 2
  | 43 => 3
  | _ => 0

set_option maxRecDepth 4000
set_option maxHeartbeats 2000000

theorem rows0 : ∀ t : Fin (2*64), row 64 13 thin p0 t.val := by decide

theorem thin_six (x n h : ℕ) (hx : high x n) (hh : x ≤ 2^h) :
    n ≤ 161*h + 320 + 416 * visits (fun z => thin (z%64)) x n := by
  have u := count (by decide) rows0 x n h hx hh
  have hb : ∀ i : Fin 64, p0 i.val ≤ 10 := by decide
  have v := hb ⟨x%64, Nat.mod_lt _ (by decide)⟩
  simp only at v
  omega

theorem rows1 : ∀ t : Fin 128,
    2*(t.val%2) + p1 (step t.val % 64) ≤
       1 + p1 (t.val % 64) + 4*three (t.val % 64) := by decide

theorem sharp (x n : ℕ) :
    2 * grade x n ≤ n + p1 (x%64) + 4 * visits (fun z => three (z%64)) x n := by
  induction n generalizing x with
  | zero =>
    simp only [grade, visits, Nat.mul_zero]
    omega
  | succ n ih =>
    have h := rows1 ⟨x%(2*64), Nat.mod_lt _ (by decide)⟩
    simp only [step_mod, Nat.mod_mul_right_mod, Nat.mod_mul_left_mod] at h
    specialize ih (step x)
    have ge : grade x (n+1) = x%2 + grade (step x) n := rfl
    rw [ge, visits]
    omega

theorem low_six (x n h : ℕ) (hx : high x n) (hh : x ≤ 2^h) :
    33*n ≤ 161*h + 384 + 512 * visits (fun z => three (z%64)) x n := by
  have u := sharp x n
  have l := high_grade x n h hx hh
  have hb : ∀ i : Fin 64, p1 i.val ≤ 3 := by decide
  have v := hb ⟨x%64, Nat.mod_lt _ (by decide)⟩
  simp only at v
  omega

#print axioms count
#print axioms thin_six
#print axioms low_six

end IntegralOrbits.LowBand
