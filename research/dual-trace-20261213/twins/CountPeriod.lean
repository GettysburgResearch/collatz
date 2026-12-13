import Std

/-! Low binomial coefficients modulo 3^v have period 3^(h+v) in the
top index when the bottom index is at most 3^h. This is the count
precision used for unordered products in DIVIDED.md. -/
namespace CountPeriod

def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1,k+1 => binom n k + binom n (k+1)

theorem weighted (n k : Nat) :
    (k+1) * binom (n+1) (k+1) = (n+1) * binom n k := by
  induction n generalizing k with
  | zero =>
    cases k <;> simp [binom]
  | succ n ih =>
    rw [binom.eq_3 (n+1) k, Nat.mul_add, ih, Nat.succ_mul k, Nat.succ_mul (n+1)]
    suffices k * binom (n+1) k + (n+1) * binom n k = (n+1) * binom (n+1) k by
      omega
    cases k with
    | zero => simp [binom]
    | succ k => rw [ih, binom.eq_3 n k, Nat.mul_add]

theorem cancelUnit (v a b : Nat) (ha : a%3 ≠ 0) (hd : 3^v ∣ a*b) :
    3^v ∣ b := by
  induction v generalizing b with
  | zero => simp
  | succ v ih =>
    rw [Nat.pow_succ'] at hd
    have hv : 3 ∣ a*b := Nat.dvd_trans (Nat.dvd_mul_right _ _) hd
    have hm := Nat.mod_eq_zero_of_dvd hv
    rw [Nat.mul_mod] at hm
    have hb : b%3=0 := by
      rcases (show a%3=1 ∨ a%3=2 by omega) with h|h <;> rw [h] at hm <;> omega
    obtain ⟨x,hx⟩ := Nat.dvd_of_mod_eq_zero hb
    rw [hx, Nat.mul_left_comm] at hd
    rw [hx, Nat.pow_succ']
    exact Nat.mul_dvd_mul_left 3 (ih x (Nat.dvd_of_mul_dvd_mul_left (by decide) hd))

theorem strip (h v a b : Nat) (ha : 0<a) (hu : a ≤ 3^h)
    (hd : 3^(h+v) ∣ a*b) : 3^v ∣ b := by
  induction h generalizing a with
  | zero =>
    have : a=1 := by simp at hu; omega
    simpa [this] using hd
  | succ h ih =>
    by_cases hm : a%3=0
    · obtain ⟨x,hx⟩ := Nat.dvd_of_mod_eq_zero hm
      rw [hx, Nat.pow_succ'] at hu
      rw [Nat.succ_add, Nat.pow_succ', hx, Nat.mul_assoc] at hd
      exact ih x (by omega) (by omega) (Nat.dvd_of_mul_dvd_mul_left (by decide) hd)
    · exact cancelUnit v a b hm (Nat.dvd_trans (Nat.pow_dvd_pow 3 (by omega)) hd)

theorem period (h v n k : Nat) (hk : k ≤ 3^h) :
    binom (n+3^(h+v)) k % 3^v = binom n k % 3^v := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => simp [binom]
    | succ k =>
      rw [Nat.zero_add, binom.eq_2, Nat.zero_mod]
      apply Nat.mod_eq_zero_of_dvd
      apply strip h v (k+1) _ (by omega) hk
      generalize he : 3^(h+v) = t
      cases t with
      | zero => exact False.elim ((Nat.ne_of_gt (Nat.pow_pos (by decide : 0 < 3))) he)
      | succ n => rw [weighted]; exact Nat.dvd_mul_right _ _
  | succ n ih =>
    cases k with
    | zero => simp [binom]
    | succ k =>
      rw [Nat.succ_add, binom.eq_3, binom.eq_3 n k, Nat.add_mod, ih k (by omega),
        ih (k+1) hk, ← Nat.add_mod]

end CountPeriod
