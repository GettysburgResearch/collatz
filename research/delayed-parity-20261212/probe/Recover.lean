import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
Deterministic digit recovery from simultaneous parity matches.
Time runs from zero. Only the arithmetic implication is formalized.
-/
namespace SharedProbe

def bit (x : ℤ) : ℕ := (x % 2).toNat

def T (x : ℤ) : ℤ := (3^bit x * x + (bit x : ℤ)) / 2

def atTime (x : ℤ) : ℕ → ℤ
  | 0 => x
  | t+1 => T (atTime x t)

def count (x : ℤ) : ℕ → ℕ
  | 0 => 0
  | t+1 => count x t + bit (atTime x t)

def carry (x : ℤ) : ℕ → ℤ
  | 0 => 0
  | t+1 => 3^bit (atTime x t) * carry x t + 2^t * (bit (atTime x t) : ℤ)

theorem step (x : ℤ) : 2 * T x = 3^bit x * x + (bit x : ℤ) := by
  have h : bit x = 0 ∨ bit x = 1 := by unfold bit; omega
  unfold T
  rcases h with h|h <;> rw [h] <;> norm_num <;> unfold bit at h <;> omega

theorem unfoldPath (x : ℤ) (t : ℕ) :
    2^t * atTime x t = 3^count x t * x + carry x t := by
  induction t with
  | zero => simp [count, carry, atTime]
  | succ t ih =>
    rw [atTime, pow_succ, mul_assoc, step, count, carry, pow_add]
    linear_combination 3^bit (atTime x t) * ih

def Match (x y : ℤ) (r : ℕ) : Prop :=
  ∀ i < r, bit (atTime x i) = bit (atTime y i)

theorem sameWord {x y : ℤ} {r : ℕ} (h : Match x y r) :
    count x r = count y r ∧ carry x r = carry y r := by
  induction r with
  | zero => simp [count, carry]
  | succ r ih =>
    obtain ⟨p, b⟩ := ih (fun i hi => h i (by omega))
    simp [count, carry, p, b, h r (by omega)]

theorem odd_cancel {a b : ℤ} {k : ℕ} (odd : a % 2 = 1)
    (h : 2^k ∣ a * b) : (2 : ℤ)^k ∣ b := by
  induction k generalizing b with
  | zero => simp
  | succ k ih =>
    rw [pow_succ'] at h
    have hb : (2 : ℤ) ∣ b := by
      have u := Int.dvd_iff_emod_eq_zero.mp (dvd_trans (dvd_mul_right _ _) h)
      rw [Int.mul_emod, odd, one_mul, Int.emod_emod] at u
      exact Int.dvd_iff_emod_eq_zero.mpr u
    obtain ⟨w, rfl⟩ := hb
    rw [mul_left_comm a 2 w] at h
    rw [pow_succ']
    apply mul_dvd_mul_left
    exact ih ((Int.mul_dvd_mul_iff_left (by decide : (2:ℤ) ≠ 0)).mp h)

theorem congr_of_match {x y : ℤ} {r : ℕ} (h : Match x y r) :
    (2 : ℤ)^r ∣ y - x := by
  obtain ⟨p,b⟩ := sameWord h
  have ho : (3 : ℤ)^count y r % 2 = 1 := by
    have hh := (show (3:ℤ) ≡ 1 [ZMOD 2] from by decide).pow (count y r)
    rw [one_pow] at hh
    exact hh
  apply odd_cancel ho
  have u := unfoldPath x r
  rw [p,b] at u
  exact ⟨atTime y r - atTime x r, by
    linear_combination u - unfoldPath y r⟩

/-- The intercept discrepancy is an integer, even for signed inputs. -/
def tag (x y : ℤ) (t : ℕ) := (carry y t - carry x t) / 2^t

theorem identity (a c x : ℤ) (t p q : ℕ)
    (hp : count x t = p) (hq : count (a*x+c) t = q) :
    2^t * (atTime (a*x+c) t - atTime x t) =
      (3^q*a-3^p)*x + 3^q*c + (carry (a*x+c) t - carry x t) := by
  have h := unfoldPath x t
  have g := unfoldPath (a*x+c) t
  rw [hp] at h
  rw [hq] at g
  linear_combination g - h

/-- Given the input through j bits, both counts and one signed carry tag
determine the next r bits on the stated match event. -/
theorem recover
    {a c x x' H : ℤ} {j v r p q : ℕ}
    (hp : count x (v+j) = p) (hq : count (a*x+c) (v+j) = q)
    (hp' : count x' (v+j) = p) (hq' : count (a*x'+c) (v+j) = q)
    (hs : 3^q*a-3^p = 2^v*H) (ho : H % 2 = 1)
    (hl : (2:ℤ)^j ∣ x'-x)
    (hb : tag x (a*x+c) (v+j) = tag x' (a*x'+c) (v+j))
    (hm : Match (atTime x (v+j)) (atTime (a*x+c) (v+j)) r)
    (hm' : Match (atTime x' (v+j)) (atTime (a*x'+c) (v+j)) r) :
    (2:ℤ)^(j+r) ∣ x'-x := by
  let t := v+j
  let u := carry (a*x+c) t - carry x t
  let w := carry (a*x'+c) t - carry x' t
  let d := atTime (a*x+c) t - atTime x t
  let d' := atTime (a*x'+c) t - atTime x' t
  have e : 2^t*(d'-d) = 2^v*H*(x'-x) + (w-u) := by
    dsimp only [d', d, w, u, t]
    rw [← hs]
    linear_combination identity a c x' (v+j) p q hp' hq' - identity a c x (v+j) p q hp hq
  obtain ⟨z,hz⟩ := hl
  have hh : u ≡ w [ZMOD 2^t] := by
    apply Int.modEq_iff_dvd.mpr
    use d'-d-H*z
    rw [hz] at e
    dsimp only [t] at e ⊢
    rw [pow_add] at e ⊢
    linear_combination -e
  have he : u = w := by
    have hu := Int.mul_ediv_add_emod u (2^t)
    change u / 2^t = w / 2^t at hb
    change u % 2^t = w % 2^t at hh
    rw [hb,hh] at hu
    exact hu.symm.trans (Int.mul_ediv_add_emod w (2^t))
  have hd : (2:ℤ)^r ∣ d'-d :=
    Int.dvd_sub (congr_of_match hm') (congr_of_match hm)
  obtain ⟨l,hl⟩ := hd
  rw [← he, sub_self, add_zero, hl] at e
  have hv : (2:ℤ)^v ≠ 0 := pow_ne_zero _ (by decide)
  apply odd_cancel ho
  use l
  apply Int.eq_of_mul_eq_mul_left hv
  rw [show t = v+j from rfl, pow_add] at e
  rw [pow_add]
  linear_combination -e

#print axioms recover
end SharedProbe
