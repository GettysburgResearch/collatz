import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.Ring

/-! The count selection used in CLUSTERS §5. The coefficients can be
arbitrary residues, with the coefficient of the power of 3 a unit. -/
namespace OrdinaryDescent.OrderThree

theorem square_step (j : ℕ) :
    ∃ z : ℕ, 3^(2^(j+1)) = 1 + 2^(j+3)*(2*z+1) := by
  induction j with
  | zero => exact ⟨0,rfl⟩
  | succ j ih =>
    obtain ⟨z,hz⟩ := ih
    refine ⟨z + 2^(j+1)*(2*z+1)^2, ?_⟩
    rw [pow_succ 2 (j+1),pow_mul,hz]
    ring

theorem one_more (a u z : ℕ) (ha : a = 1 + 2*u*(2*z+1)) :
    a ≡ 1 + 2*u [MOD 4*u] := by
  rw [ha,show 1+2*u*(2*z+1) = 1+2*u+4*u*z by ring]
  exact Nat.add_mul_mod_self_left (1+2*u) (4*u) z

theorem square_unit {a v : ℕ} (ha : a ≡ 1 + 2*v [MOD 4*v]) :
    a^2 ≡ 1 [MOD 4*v] := by
  apply (ha.pow 2).trans
  rw [show (1+2*v)^2 = 1+4*v*(v+1) by ring]
  exact Nat.add_mul_mod_self_left 1 (4*v) (v+1)

theorem odd_power {a v : ℕ} (ha : a ≡ 1 + 2*v [MOD 4*v]) (s : ℕ) :
    a^(2*s+1) ≡ 1 + 2*v [MOD 4*v] := by
  rw [pow_succ,pow_mul]
  have hs := (square_unit ha).pow s
  rw [one_pow] at hs
  simpa only [one_mul] using hs.mul ha

theorem distinct {u : ℕ} (hu : 0 < u) :
    ¬ (1 + 2*u ≡ 1 [MOD 4*u]) := by
  change ¬ ((1+2*u)%(4*u) = 1%(4*u))
  rw [Nat.mod_eq_of_lt (by omega : 1+2*u < 4*u),
      Nat.mod_eq_of_lt (by omega : 1 < 4*u)]
  omega

theorem divides {d k : ℕ} (h : 3^d ≡ 1 [MOD 2^(k+2)]) : 2^k ∣ d := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hs : 2^k ∣ d := ih (h.of_dvd (Nat.pow_dvd_pow _ (by omega)))
    obtain ⟨q,hq⟩ := hs
    by_cases even : q%2=0
    · refine ⟨q/2,?_⟩
      rw [hq,pow_succ,mul_assoc,show 2*(q/2) = q by omega]
    have he : q = 2*(q/2)+1 := by omega
    rw [hq,pow_mul,he] at h
    cases k with
    | zero =>
      have h4 : 3^(2*(q/2)+1) ≡ 1 [MOD 4] := h.of_dvd (by decide)
      exact (distinct (u := 1) (by decide)
        ((odd_power (a:=3) (by decide) (q/2)).symm.trans h4)).elim
    | succ k =>
      obtain ⟨z,hz⟩ := square_step k
      have hc := one_more (3^(2^(k+1))) (2^(k+2)) z (by rw [hz]; ring)
      rw [show 2^(k+1+1+2) = 4*2^(k+2) by ring] at h
      exact (distinct (u := 2^(k+2)) (Nat.pow_pos (by decide))
        ((odd_power hc (q/2)).symm.trans h)).elim

theorem unique_le {u v k : ℕ} (lo : u ≤ v) (hi : v < 2^k)
    (h : 3^u ≡ 3^v [MOD 2^(k+2)]) : u = v := by
  have ht : 3^u * 3^(v-u) ≡ 3^u * 1 [MOD 2^(k+2)] := by
    rw [← pow_add,Nat.add_sub_of_le lo,mul_one]
    exact h.symm
  have hc := (show Nat.Coprime 2 3 by decide).pow (k+2) u
  have hd := divides (Nat.ModEq.cancel_left_of_coprime hc ht)
  by_contra ne
  have := Nat.le_of_dvd (by omega : 0 < v-u) hd
  omega

/-- At most one candidate count below the order can reach the target
congruence with the prescribed continuation data. -/
theorem unique_count {b c u v k : ℕ}
    (unit : Nat.Coprime 2 b) (hu : u < 2^k) (hv : v < 2^k)
    (left : b*3^u + c ≡ 0 [MOD 2^(k+2)])
    (right : b*3^v + c ≡ 0 [MOD 2^(k+2)]) : u = v := by
  have hc := Nat.ModEq.add_right_cancel' c (left.trans right.symm)
  have ht := Nat.ModEq.cancel_left_of_coprime (unit.pow_left (k+2)) hc
  rcases le_total u v with h|h
  · exact unique_le h hv ht
  · exact (unique_le h hu ht.symm).symm

#print axioms divides
#print axioms unique_count
end OrdinaryDescent.OrderThree
