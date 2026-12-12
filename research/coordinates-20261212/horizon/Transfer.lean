import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Finite arithmetic for TRANSFER.md in the shifted coordinate v = y+1.
The rational V state w has numerator z and fixed odd denominator D.
All computations use integers, including for negative z.
-/

namespace Horizon.Transfer

def next (v : ℤ) := if v % 2 = 0 then 3*v/2 else (v+1)/2

def update (D z : ℤ) := if z % 2 = 0 then 3*z/2 else (z-D)/2

def walk : ℕ → ℤ → ℤ
  | 0,v => v
  | n+1,v => walk n (next v)

def shadow (D : ℤ) : ℕ → ℤ → ℤ
  | 0,z => z
  | n+1,z => shadow D n (update D z)

def falls : ℕ → ℤ → ℕ
  | 0,_ => 0
  | n+1,v => (if v%2=0 then 0 else 1) + falls n (next v)

def cost (D : ℤ) : ℕ → ℤ → ℕ
  | 0,_ => 0
  | n+1,z => (if z%2=0 then 0 else 1) + cost D n (update D z)

theorem one {D v z b : ℤ} (hd : D%2=1) (he : D*v+z = 2*b) :
    v%2 = z%2 ∧
    D*next v + update D z = if z%2=0 then 3*b else b := by
  have hp : v%2 = z%2 := by
    have h := congrArg (fun u : ℤ => u%2) he
    rw [Int.add_emod, Int.mul_emod D, hd] at h
    omega
  refine ⟨hp, ?_⟩
  unfold next update
  rw [hp]
  split
  · have hv : 2*(3*v/2)=3*v := by omega
    have hz : 2*(3*z/2)=3*z := by omega
    linarith [congrArg (fun w : ℤ => D*w) hv]
  · have hv : 2*((v+1)/2)=v+1 := by omega
    have hz : 2*((z-D)/2)=z-D := by omega
    linarith [congrArg (fun w : ℤ => D*w) hv]

theorem transport {D : ℤ} (hd : D%2=1) (n : ℕ) {v z b : ℤ}
    (he : D*v+z=2^n*b) :
    falls n v = cost D n z ∧
    D*walk n v + shadow D n z = 3^(n-cost D n z)*b ∧ cost D n z ≤ n := by
  induction n generalizing v z b with
  | zero => simpa [falls, cost, walk, shadow] using he
  | succ n ih =>
    rw [pow_succ', mul_assoc] at he
    obtain ⟨hp, h⟩ := one hd he
    rw [falls, cost, hp, walk, shadow]
    split at h
    · rename_i p
      rw [ite_eq_left p, zero_add, zero_add]
      have eq : 3 * (2^n*b) = 2^n*(3*b) := by ring
      obtain ⟨h₁,h₂,h₃⟩ := ih (h.trans eq)
      rw [show n+1-cost D n (update D z) = n-cost D n (update D z)+1 by omega, pow_succ]
      exact ⟨h₁,by rw [h₂];ring,by omega⟩
    · rename_i p
      rw [ite_eq_right p]
      obtain ⟨h₁,h₂,h₃⟩ := ih h
      rw [show n+1-(1+cost D n (update D z)) = n-cost D n (update D z) by omega]
      exact ⟨by rw [h₁],h₂,by omega⟩

theorem bounds {D : ℤ} (hd : 0 < D) (ho : D%2=1) (n : ℕ) {z : ℤ}
    (hit : shadow D n z = 0) : 0 ≤ z ∧ z ≤ D*(2^(cost D n z)-1) := by
  induction n generalizing z with
  | zero =>
    rw [shadow] at hit
    simp [cost, hit]
  | succ n ih =>
    obtain ⟨lo,hi⟩ := ih (z := update D z) hit
    rw [cost]
    by_cases p : z%2=0
    · rw [ite_eq_left p, zero_add]
      have z' : 2*update D z = 3*z := by rw [update, ite_eq_left p]; omega
      omega
    · rw [ite_eq_right p, add_comm 1, pow_succ]
      have z' : 2*update D z = z-D := by rw [update, ite_eq_right p]; omega
      constructor <;> linarith

theorem odd_hitting {D z : ℤ} (hd : 0 < D) (ho : D%2=1) (n : ℕ)
    (odd : z%2 = 1) (hit : shadow D n z = 0) : D ≤ z := by
  cases n with
  | zero => rw [shadow] at hit; omega
  | succ n =>
    have lo := (bounds hd ho n (z := update D z) hit).1
    rw [update, odd] at lo
    split at lo <;> omega

theorem grade_bound {D z : ℤ} (hd : 0 < D) (ho : D%2=1) {n m h f : ℕ}
    (odd : z%2=1) (hit : shadow D n z = 0)
    (hit' : shadow D m (3^h*z) = 0) (budget : cost D m (3^h*z) ≤ h+f) :
    (3:ℤ)^h < 2^(h+f) := by
  have lo := odd_hitting hd ho n odd hit
  have hi := (bounds hd ho m hit').2
  have p : (2:ℤ)^(cost D m (3^h*z)) ≤ 2^(h+f) :=
    pow_le_pow_right₀ (by decide) budget
  apply lt_of_mul_lt_mul_left _ hd.le
  linarith [mul_le_mul_of_nonneg_left lo (show 0 ≤ (3:ℤ)^h by positivity),
            mul_le_mul_of_nonneg_left p hd.le]

theorem pair_base {v : ℤ} (hv : v%4=3) :
    walk 2 v = walk 2 (3*v) ∧ falls 2 (3*v) = falls 2 v + 1 := by
  simp only [walk, falls, next]
  split_ifs <;> omega

theorem odd_prefix (n m : ℕ) (v : ℤ) :
    walk (n+m) (2^n*v) = walk m (3^n*v) ∧
    falls (n+m) (2^n*v) = falls m (3^n*v) := by
  induction n generalizing v with
  | zero => simp
  | succ n ih =>
    rw [show n+1+m=n+m+1 by omega, walk, falls, pow_succ' 2, mul_assoc]
    have he : (2*(2^n*v))%2=0 := by omega
    have hn : next (2*(2^n*v))=2^n*(3*v) := by
      rw [next, ite_eq_left he,
        show 3*(2*(2^n*v))=2*(2^n*(3*v)) by ring]
      omega
    rw [hn, ite_eq_left he, zero_add, pow_succ 3, mul_assoc]
    exact ih (3*v)

theorem power (j : ℕ) : (3:ℤ)^(2*j)%4=1 := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [mul_add, mul_one, pow_add, Int.mul_emod, ih]
    rfl

/-- Each vertical pair has a common arrival and exactly one extra fall
in the higher member. -/
theorem paired {v : ℤ} {n : ℕ} (hv : 3^n*v%4=3) (j : ℕ) :
    let x := (3:ℤ)^(2*j)*(2^n*v)
    walk (n+2) x = walk (n+2) (3*x) ∧
    falls (n+2) (3*x) = falls (n+2) x + 1 := by
  have pe : (3:ℤ)^n * (3^(2*j) * v) % 4 = 3 := by
    rw [mul_left_comm, Int.mul_emod, power, hv]
    rfl
  have h1 := odd_prefix n 2 (3^(2*j)*v)
  have h2 := odd_prefix n 2 (3*(3^(2*j)*v))
  dsimp only
  rw [mul_left_comm (3^(2*j)) (2^n), mul_left_comm 3 (2^n),
      h1.1, h1.2, h2.1, h2.2, mul_left_comm (3^n) 3]
  exact pair_base pe

end Horizon.Transfer
