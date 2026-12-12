import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Algebra.GCDMonoid.Nat
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! The common-divisor accounting and arbitrary exponent step in INTERPOLATION. -/

namespace OrbitInterpolation

def charge (n : ℕ) (l : List ℕ) : ℕ := (l.map (fun a => Nat.gcd a n)).prod

def overlap : List ℕ → ℕ
  | [] => 1
  | a :: l => charge a l * overlap l

theorem charge_mul (b m : ℕ) (l : List ℕ) :
    charge (b*m) l ∣ charge b l * charge m l := by
  induction l with
  | nil => simp [charge]
  | cons a l ih =>
    have step : Nat.gcd a (b*m) ∣ Nat.gcd a b * Nat.gcd a m := gcd_mul_dvd_mul_gcd a b m
    change Nat.gcd a (b*m) * charge (b*m) l ∣
      (Nat.gcd a b * charge b l) * (Nat.gcd a m * charge m l)
    rw [mul_mul_mul_comm (Nat.gcd a b)]
    exact Nat.mul_dvd_mul step ih

theorem charge_mono {b a : ℕ} (h : b ∣ a) (l : List ℕ) : charge b l ∣ charge a l := by
  induction l with
  | nil => simp [charge]
  | cons x l ih => exact Nat.mul_dvd_mul (Nat.gcd_dvd_gcd_of_dvd_right x h) ih

theorem all_charges (l : List ℕ) (n : ℕ) : charge n l ∣ n * overlap l := by
  induction l generalizing n with
  | nil => simp [charge]
  | cons a l ih =>
    let b := Nat.gcd a n
    obtain ⟨m,hm⟩ := Nat.gcd_dvd_right a n
    have h : charge n l ∣ charge a l * (m * overlap l) := by
      have t : charge n l ∣ charge b l * charge m l := by
        have e : n = b*m := hm
        exact e.symm ▸ charge_mul b m l
      exact Nat.dvd_trans t (Nat.mul_dvd_mul (charge_mono (Nat.gcd_dvd_left a n) l) (ih m))
    change b * charge n l ∣ n * (charge a l * overlap l)
    have q := Nat.mul_dvd_mul (dvd_refl b) h
    have u : n * (charge a l * overlap l) = b * (charge a l * (m * overlap l)) := by
      calc
        _ = (b*m)*(charge a l * overlap l) := congrArg (· * (charge a l * overlap l)) hm
        _ = _ := by ac_rfl
    rw [u]
    exact q

/-- Every common divisor list of one integer costs only the pair overlaps. -/
theorem interpolation_budget (l : List ℕ) (n : ℕ) (h : ∀ a ∈ l, a ∣ n) :
    l.prod ∣ n * overlap l := by
  have e : charge n l = l.prod := by
    induction l with
    | nil => rfl
    | cons a l ih =>
      change Nat.gcd a n * charge n l = a * l.prod
      rw [Nat.gcd_eq_left (h a (by simp)), ih (by intro x hx; exact h x (by simp [hx]))]
  rw [← e]
  exact all_charges l n

theorem common_prod (x : ℕ) (l : List ℕ) : Nat.gcd x l.prod ∣ charge x l := by
  induction l with
  | nil => simp [charge]
  | cons a l ih =>
    change Nat.gcd x (a*l.prod) ∣ Nat.gcd a x * charge x l
    rw [Nat.gcd_comm a x]
    exact Nat.dvd_trans (gcd_mul_dvd_mul_gcd x a l.prod) (Nat.mul_dvd_mul dvd_rfl ih)

/-- Here L can be the largest absolute exponent of a signed relation. -/
theorem retain {x N L : ℕ} (l : List ℕ) (hx : 0 < x) (h : x^L ∣ N * l.prod^L) :
    x^L ∣ N * (charge x l)^L := by
  let g := Nat.gcd x l.prod
  have hg : 0 < g := Nat.gcd_pos_of_pos_left _ hx
  have cp : Nat.Coprime ((x/g)^L) ((l.prod/g)^L) :=
    (Nat.coprime_div_gcd_div_gcd hg).pow _ _
  have xd : (x/g)^L * g^L = x^L := by
    rw [← Nat.mul_pow, Nat.div_mul_cancel (Nat.gcd_dvd_left x l.prod)]
  have yd : (l.prod/g)^L * g^L = l.prod^L := by
    rw [← Nat.mul_pow, Nat.div_mul_cancel (Nat.gcd_dvd_right x l.prod)]
  have ht : (x/g)^L ∣ N := by
    apply cp.dvd_of_dvd_mul_right
    apply (Nat.mul_dvd_mul_iff_right (Nat.pow_pos (n := L) hg)).mp
    rw [xd, Nat.mul_assoc, yd]
    exact h
  rw [← xd]
  exact Nat.mul_dvd_mul ht (pow_dvd_pow_of_dvd (common_prod x l) L)

#print axioms interpolation_budget
#print axioms retain

end OrbitInterpolation
