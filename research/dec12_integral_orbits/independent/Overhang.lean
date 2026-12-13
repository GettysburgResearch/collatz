import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
A finite reconstruction theorem for the character calculation in OVERHANG.md.
At time i the centered phase is x i / 3^(R i), with -1/2 < phase ≤ 1/2.
M and Q are powers of two and three. We keep the letter log_2(M) as L.
The ceiling condition for a window makes every earlier state recoverable.
-/

namespace IntegralOrbits.Overhang

lemma odd_three (r : ℕ) : ∃ z : ℤ, (3:ℤ)^r = 2*z + 1 := by
  induction r with
  | zero => exact ⟨0, by decide⟩
  | succ r ih =>
    obtain ⟨z, hz⟩ := ih
    exact ⟨3*z+1, by rw [pow_succ, hz]; ring⟩

lemma remove_two (r : ℕ) (u : ℤ) (h : (3:ℤ)^r ∣ 2*u) : (3:ℤ)^r ∣ u := by
  obtain ⟨z,hz⟩ := odd_three r
  have e : u = 3^r*u - z*(2*u) := by rw [hz]; ring
  obtain ⟨w,hw⟩ := h
  exact ⟨u-z*w, by rw [mul_sub, show (3:ℤ)^r*(z*w) = z*(3^r*w) by ring, ← hw]; exact e⟩

lemma remove_binary (r l : ℕ) (u : ℤ)
    (h : (3:ℤ)^r ∣ 2^l*u) : (3:ℤ)^r ∣ u := by
  induction l with
  | zero => simpa using h
  | succ l ih =>
    rw [show (2:ℤ)^(l+1)*u = 2*(2^l*u) by ring] at h
    exact ih (remove_two _ _ h)

def Center (d x : ℤ) : Prop := -d < 2*x ∧ 2*x ≤ d

lemma center_diff {d x y : ℤ} (hx : Center d x) (hy : Center d y) :
    -d < x-y ∧ x-y < d := by
  unfold Center at *
  omega

lemma separated {d D u : ℤ} (_hd : 0 < d) (hl : d ≤ D)
    (h : -d < D*u ∧ D*u < d) : u = 0 := by
  by_cases he : u = 0
  · exact he
  rcases lt_or_gt_of_ne he with hn|hp
  · have : D*u ≤ D*(-1) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    omega
  · have : D*1 ≤ D*u := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    omega

variable {L R : ℕ → ℕ} {x y a b : ℕ → ℤ}

structure Lift (L R : ℕ → ℕ) (x a : ℕ → ℤ) : Prop where
  center : ∀ i, Center (3^(R i)) (x i)
  step : ∀ i, x (i+1) = 2^(L i)*x i + 3^(R i)*a i

lemma earlier (h : Lift L R x a) (h' : Lift L R y b) (k : ℕ)
    (hk : x k = y k) : x 0 = y 0 := by
  induction k with
  | zero => exact hk
  | succ k ih =>
    apply ih
    rw [h.step, h'.step] at hk
    have hd : (3:ℤ)^R k ∣ 2^(L k)*(x k-y k) := by
      exact ⟨b k - a k, by rw [mul_sub,mul_sub]; omega⟩
    obtain ⟨u,hu⟩ := remove_binary _ _ _ hd
    have hh := center_diff (h.center k) (h'.center k)
    rw [hu] at hh
    have hu' := separated (show (0:ℤ) < 3^R k from by positivity) le_rfl hh
    rw [hu'] at hu
    omega

def duration (L : ℕ → ℕ) (k : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => duration L k n + L (k+n)

lemma same_labels (h : Lift L R x a) (h' : Lift L R y b) (k n : ℕ)
    (ha : ∀ i < n, a (k+i) = b (k+i)) :
    x (k+n) - y (k+n) = 2^(duration L k n)*(x k-y k) := by
  induction n with
  | zero => simp [duration]
  | succ n ih =>
    have ht := ih (fun i hi => ha i (by omega))
    rw [← Nat.add_assoc, h.step, h'.step, ha n (by omega), duration, pow_add]
    rw [add_sub_add_right_eq_sub, ← mul_sub, ht]
    ring

theorem recovery (h : Lift L R x a) (h' : Lift L R y b) (k n : ℕ)
    (ha : ∀ i < n, a (k+i) = b (k+i))
    (width : (3:ℤ)^(R (k+n)) ≤ 2^(duration L k n)) :
    x 0 = y 0 := by
  have hh := center_diff (h.center (k+n)) (h'.center (k+n))
  rw [same_labels h h' k n ha] at hh
  have hzero := separated (show (0:ℤ) < 3^R (k+n) from by positivity) width hh
  exact earlier h h' k (by omega)

end IntegralOrbits.Overhang

#print axioms IntegralOrbits.Overhang.recovery
