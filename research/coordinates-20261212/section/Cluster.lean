import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.Ring

/-!
Dyadic collisions in CLUSTER.  Starting with the first zero at
physical date one, use the numerator of the shifted label y+1.
-/
namespace TritCluster

theorem oddTerm (i u : ℕ) : ¬ 2^(i+1) ∣ (2:ℕ)^i*3^u := by
  rw [pow_succ, Nat.mul_dvd_mul_iff_left (Nat.pow_pos (by decide : 0 < 2))]
  rw [Nat.two_dvd_ne_zero, Nat.pow_mod]
  simp

theorem order {i j h u v w : ℕ} (hj : j < h) (hw : 2^(j+1) ∣ w)
    (c : 2^i*3^u ≡ 2^j*3^v + w [MOD 2^h]) : i = j := by
  by_cases h₁ : i < j
  · have t : 2^(i+1) ∣ 2^j*3^v + w :=
      Nat.dvd_add (dvd_mul_of_dvd_left (pow_dvd_pow 2 h₁) _)
        (dvd_trans (pow_dvd_pow 2 (by omega : i+1 ≤ j+1)) hw)
    exact False.elim (oddTerm i u ((c.dvd_iff (pow_dvd_pow 2 (by omega))).mpr t))
  by_cases h₂ : j < i
  · have t : 2^(j+1) ∣ 2^i*3^u :=
      dvd_mul_of_dvd_left (pow_dvd_pow 2 h₂) _
    exact False.elim (oddTerm j v ((Nat.dvd_add_left hw).mp
      ((c.dvd_iff (pow_dvd_pow 2 hj)).mp t)))
  omega

theorem threeZeros {p q h : ℕ} (hp : 2 ≤ p) (hq : p < q) (ht : q ≤ h)
    (c : 3^(h-1) ≡ 3^(h-3) +
      (2^(p-1)*3^(h-p-1) + 2^(q-1)*3^(h-q)) [MOD 2^h]) :
    p = 4 ∧ q = 7 ∧ 7 ≤ h ∧ h ≤ 9 := by
  have t : 3^(h-1) = 3^(h-3) + 2^3*3^(h-3) := by
    rw [show h-1 = h-3+2 by omega, pow_add]; ring
  rw [t] at c
  have c₁ := Nat.ModEq.add_left_cancel (Nat.ModEq.refl _) c
  have hm : 2^(p-1+1) ∣ 2^(q-1)*3^(h-q) :=
    dvd_mul_of_dvd_left (pow_dvd_pow 2 (by omega)) _
  have pp := order (by omega) hm c₁
  have e : p = 4 := by omega
  subst p
  have t₂ : 2^3*3^(h-3) = 2^(4-1)*3^(h-4-1) + 2^6*3^(h-5) := by
    rw [show h-3 = h-5+2 by omega, show h-4-1 = h-5 by omega, pow_add]; ring
  rw [t₂] at c₁
  have c₂ := Nat.ModEq.add_left_cancel (Nat.ModEq.refl _) c₁
  have eq := order (by omega) (dvd_zero _) (show
    2^6*3^(h-5) ≡ 2^(q-1)*3^(h-q) + 0 [MOD 2^h] by simpa using c₂)
  have e : q = 7 := by omega
  subst q
  have t₃ : 2^6*3^(h-5) = 2^(7-1)*3^(h-7) + 2^9*3^(h-7) := by
    rw [show h-5 = h-7+2 by omega, pow_add]; ring
  rw [t₃] at c₂
  have c₃ : 2^9*3^(h-7) ≡ 0 [MOD 2^h] :=
    Nat.ModEq.add_left_cancel (Nat.ModEq.refl (2^(7-1)*3^(h-7))) (by
      rw [Nat.add_zero]
      exact c₂)
  refine ⟨rfl,rfl,ht,?_⟩
  by_contra hh
  exact oddTerm 9 (h-7) (dvd_trans (pow_dvd_pow 2 (by omega))
    (Nat.modEq_zero_iff_dvd.mp c₃))

def words : ℕ → List (ℕ × ℕ)
  | 0 => [(1,1)]
  | n+1 => (words n).flatMap fun (a,k) =>
      [(3*a,k),(a+2^(n+1),k+1)]

def cluster (h : ℕ) : List (ℕ × ℕ) :=
  (words (h-1)).filter fun (a,_) => a % (2^h) == 3^(h-1) % (2^h)

set_option maxHeartbeats 800000 in
theorem shortCases :
    cluster 7 = [(729,1),(217,3),(729,2),(217,4)] ∧
    cluster 8 = [(2187,1),(651,3),(2187,2),(651,4)] ∧
    cluster 9 = [(6561,1),(1953,3),(6561,2),(1953,4)] := by
  decide +kernel

end TritCluster
