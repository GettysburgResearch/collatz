import Std

/-!
Arithmetic windows for a possible least positive Collatz exception.
The estimates are over natural numbers only.
-/
namespace Collatz.Gaps

private def P (d n : Nat) := 6*d^3 + 3*d*n^2
private def Q (d n : Nat) := 6*d^2*n + n^3

private theorem cubic_step {d n : Nat} (h : 3*n + 2 ≤ 3*d) :
    (d+1)*P d (n+1) + d*Q d n ≤ d * P d n + (d+1)*Q d (n+1) := by
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le h
  have e : d * P d n + (d+1)*Q d (n+1) =
      ((d+1)*P d (n+1) + d*Q d n) + (d*k + (n+1)^3) := by
    unfold P Q
    have hmul := congrArg (fun t => d * t) hk
    grind
  rw [e]
  exact Nat.le_add_right _ _


/-- Cubic lower approximation to (d/(d+1))^n after clearing denominators. -/
private theorem cubic (d n : Nat) (h : n ≤ d) :
    (d+1)^n * P d n ≤ d^n * (6*d^3) + (d+1)^n * Q d n := by
  induction n with
  | zero => simp [P,Q]
  | succ n ih =>
    have hstep := Nat.mul_le_mul_left ((d+1)^n) (cubic_step (d := d) (n := n) (by omega))
    have hi := Nat.mul_le_mul_left d (ih (by omega))
    rw [Nat.mul_add] at hi
    have hs :
        (d+1)^(n+1) * P d (n+1) + d*((d+1)^n * Q d n) ≤
        d*((d+1)^n * P d n) + (d+1)^(n+1) * Q d (n+1) := by
      rw [Nat.pow_succ]
      calc
        _ = (d+1)^n * ((d+1)*P d (n+1) + d * Q d n) := by grind
        _ ≤ (d+1)^n * (d * P d n + (d+1)*Q d (n+1)) := hstep
        _ = _ := by grind
    rw [Nat.pow_succ d, Nat.mul_comm (d^n) d, Nat.mul_assoc d (d^n)]
    omega

private theorem half {m : Nat} (hm : 0 < m) :
    (3*m+1)^(2*m) < 2*(3*m)^(2*m) := by
  have hc := Nat.mul_le_mul_left 2 (cubic (3*m) (2*m) (by omega))
  have he : 2 * P (3*m) (2*m) = 6*(3*m)^3 + 2*Q (3*m) (2*m) + 2*m^3 := by
    unfold P Q
    grind
  have hpos := Nat.mul_pos (Nat.pow_pos (n := 2*m) (show 0 < 3*m+1 by omega))
    (Nat.mul_pos (show 0 < 2 by decide) (Nat.pow_pos (n := 3) hm))
  have hi : (3*m+1)^(2*m) * (6*(3*m)^3) + 2*((3*m+1)^(2*m)*Q (3*m) (2*m)) <
           2*((3*m+1)^(2*m)*P (3*m) (2*m)) := by
    calc
      _ < (3*m+1)^(2*m) * (6*(3*m)^3) + 2*((3*m+1)^(2*m)*Q (3*m) (2*m)) +
        (3*m+1)^(2*m) * (2*m^3) := Nat.lt_add_of_pos_right hpos
      _ = (3*m+1)^(2*m) * (6*(3*m)^3 + 2*Q (3*m) (2*m) + 2*m^3) := by grind
      _ = _ := by rw [← he]; grind
  apply Nat.lt_of_mul_lt_mul_right (a := 6*(3*m)^3)
  rw [Nat.mul_assoc 2]
  omega

private def Good (d m n : Nat) := m*(d+1)^n < n*d^n

private theorem good_up {d m n : Nat} (h : Good d m n) (hn : n ≤ d) :
    Good d m (n+1) := by
  unfold Good at *
  rw [Nat.pow_succ, Nat.pow_succ]
  calc
    _ = (m*(d+1)^n)*(d+1) := by grind
    _ < (n*d^n)*(d+1) :=
      Nat.mul_lt_mul_of_pos_right h (by omega)
    _ = d^n * (n*d+n) := by grind
    _ ≤ d^n * (n*d+d) := Nat.mul_le_mul_left _ (by omega)
    _ = _ := by grind

private theorem good_down {d m n : Nat} (h : Good d m (n+1)) (hn : d ≤ n) :
    Good d m n := by
  unfold Good at *
  rw [Nat.pow_succ, Nat.pow_succ] at h
  apply Nat.lt_of_mul_lt_mul_right (a := d+1)
  calc
    _ = m * ((d+1)^n*(d+1)) := by grind
    _ < (n+1)*(d^n*d) := h
    _ = d^n * (n*d+d) := by grind
    _ ≤ d^n * (n*d+n) := Nat.mul_le_mul_left _ (by omega)
    _ = _ := by grind

/-- On the dyadic window the single-word contribution exceeds one. -/
theorem price {m g : Nat} (hm : 0 < m) (hl : 2*m ≤ g) (hr : g ≤ 4*m) :
    m*(3*m+1)^g < g*(3*m)^g := by
  have h2 : Good (3*m) m (2*m) := by
    unfold Good
    have h := Nat.mul_lt_mul_of_pos_left (half hm) hm
    rwa [← Nat.mul_assoc, Nat.mul_comm m 2] at h
  have h4 : Good (3*m) m (4*m) := by
    unfold Good
    have h := Nat.mul_lt_mul_of_pos_left (Nat.pow_lt_pow_left (half hm) (by decide : 2 ≠ 0)) hm
    rw [Nat.mul_pow 2, ← Nat.pow_mul, ← Nat.pow_mul, show 2*m*2 = 4*m by omega] at h
    rwa [← Nat.mul_assoc, Nat.mul_comm m (2^2)] at h
  change Good (3*m) m g
  by_cases hg : g ≤ 3*m
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hl
    clear hr hl
    induction k with
    | zero => exact h2
    | succ k ih => exact good_up (n := 2*m+k) (ih (by omega)) (by omega)
  · have aux : ∀ k j : Nat, j+k = 4*m → 3*m ≤ j → Good (3*m) m j := by
      intro k
      induction k with
      | zero =>
        intro j hj _
        rw [show j = 4*m by omega]
        exact h4
      | succ k ih =>
        intro j hj hb
        exact good_down (ih (j+1) (by omega) (by omega)) hb
    exact aux (4*m-g) g (by omega) (by omega)

/-- Positive dyadic scales, including 1. -/
def Dyadic (g : Nat) := ∃ i : Nat, g = 2^i

theorem scale {m : Nat} (hm : 200 < m) :
    ∃ g, Dyadic g ∧ 512 ≤ g ∧ 2*m ≤ g ∧ g < 4*m := by
  have aux : ∀ x : Nat, 0 < x → ∃ i : Nat, 2^i ≤ x ∧ x < 2*2^i := by
    intro x
    induction x using Nat.strongRecOn with
    | ind x ih =>
      intro hx
      by_cases h : x = 1
      · exact ⟨0, by omega, by omega⟩
      obtain ⟨i,hi,hii⟩ := ih (x/2) (by omega) (by omega)
      exact ⟨i+1, by rw [Nat.pow_succ]; omega, by rw [Nat.pow_succ]; omega⟩
  obtain ⟨j,hj,hjj⟩ := aux (2*m-1) (by omega)
  let i := j+1
  have hl : 2*m ≤ 2^i := by dsimp [i]; rw [Nat.pow_succ]; omega
  have hr : 2^i < 4*m := by dsimp [i]; rw [Nat.pow_succ]; omega
  have hi : 9 ≤ i := by
    apply Classical.byContradiction; intro hc
    have hp := Nat.pow_le_pow_right (by decide : 0 < 2) (show i ≤ 8 by omega)
    omega
  exact ⟨2^i, ⟨i,rfl⟩, Nat.pow_le_pow_right (by decide : 0 < 2) hi, hl, by omega⟩

theorem trit {x : Nat} (hx : 0 < x) :
    ∃ k : Nat, 3^k ≤ x ∧ x < 3*3^k := by
  induction x using Nat.strongRecOn with
  | ind x ih =>
    by_cases h : x < 3
    · exact ⟨0, by omega, by omega⟩
    obtain ⟨k,hl,hr⟩ := ih (x/3) (by omega) (by omega)
    exact ⟨k+1, by rw [Nat.pow_succ]; omega, by rw [Nat.pow_succ]; omega⟩

private def ScaleOK (g : Nat) :=
    (g+2)^50 * 3^(31*g) < 2^50 * 2^(50*g)

set_option exponentiation.threshold 30000 in
set_option maxRecDepth 90000 in
set_option maxHeartbeats 5000000 in
private theorem initial_scale : ScaleOK 512 := by unfold ScaleOK; decide +kernel

private theorem double_scale {g : Nat} (h : ScaleOK g) : ScaleOK (g*2) := by
  unfold ScaleOK at *
  have hh := Nat.pow_lt_pow_left h (by decide : 2 ≠ 0)
  rw [Nat.mul_pow, Nat.mul_pow (2^50), ← Nat.pow_mul, ← Nat.pow_mul 3,
      ← Nat.pow_mul 2 50, ← Nat.pow_mul 2 (50*g)] at hh
  apply Nat.lt_of_mul_lt_mul_left (a := 2^50)
  calc
    _ = (2*(g*2+2))^50 * 3^(31*g*2) := by
      rw [Nat.mul_pow, Nat.mul_assoc 31, Nat.mul_assoc]
    _ ≤ ((g+2)^2)^50 * 3^(31*g*2) := by
      apply Nat.mul_le_mul_right
      apply Nat.pow_le_pow_left
      rw [show (g+2)^2 = 2*(g*2+2)+g*g by grind]
      exact Nat.le_add_right _ _
    _ = (g+2)^(50*2) * 3^(31*g*2) := by rw [← Nat.pow_mul]
    _ < 2^(50*2) * 2^(50*g*2) := hh
    _ = _ := by rw [← Nat.mul_assoc, ← Nat.pow_add 2 50 50, Nat.mul_assoc 50]

private theorem scale_ok {g : Nat} (hd : Dyadic g) (hg : 512 ≤ g) : ScaleOK g := by
  obtain ⟨i,rfl⟩ := hd
  have hi : 9 ≤ i := by
    apply Classical.byContradiction; intro hc
    have hp := Nat.pow_le_pow_right (by decide : 0 < 2) (show i ≤ 8 by omega)
    omega
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hi
  clear hg hi
  induction j with
  | zero => exact initial_scale
  | succ j ih =>
    change ScaleOK (2^((9+j)+1))
    rw [Nat.pow_succ]
    exact double_scale ih

theorem trit_bound {m g k y : Nat} (hd : Dyadic g) (hg : 512 ≤ g)
    (hm : 2*m ≤ g) (hy : 2^g * (y+1) ≤ 3^g * (m+1)) (hk : 3^k ≤ y) :
    50*k < 19*g := by
  apply Classical.byContradiction; intro h
  have hk' : 2*2^g*3^k ≤ 3^g * (g+2) := by
    calc
      _ ≤ 2*2^g*(y+1) := Nat.mul_le_mul_left _ (by omega)
      _ = 2*(2^g*(y+1)) := by grind
      _ ≤ 2*(3^g*(m+1)) := Nat.mul_le_mul_left _ hy
      _ = 3^g * (2*(m+1)) := by grind
      _ ≤ _ := Nat.mul_le_mul_left _ (by omega)
  have hi := Nat.pow_le_pow_left hk' 50
  rw [Nat.mul_pow, Nat.mul_pow 2, Nat.mul_pow (3^g), ← Nat.pow_mul, ← Nat.pow_mul,
      ← Nat.pow_mul] at hi
  have hc := scale_ok hd hg
  unfold ScaleOK at hc
  have con : 2^50 * 2^(50*g) * 3^(19*g) < 2^50 * 2^(50*g) * 3^(19*g) := by
    calc
      _ ≤ 2^50*2^(g*50)*3^(k*50) := by
        rw [Nat.mul_comm 50 g]
        exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) (by omega))
      _ ≤ 3^(g*50)*(g+2)^50 := hi
      _ = ((g+2)^50 * 3^(31*g))*3^(19*g) := by
        rw [Nat.mul_assoc, ← Nat.pow_add, Nat.mul_comm (3^(g*50)), show g*50 = 31*g+19*g by omega]
      _ < _ := Nat.mul_lt_mul_of_pos_right hc (Nat.pow_pos (by decide))
  exact Nat.lt_irrefl _ con

end Collatz.Gaps
