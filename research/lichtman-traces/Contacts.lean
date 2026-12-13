import TraceEight

/-! Exact substitution on a word coming from an unrelated ordinary start.
An integer power relation forces a true weak descent of the tested anchor. -/

namespace Contact
open TraceEight

inductive Block : ℕ → ℕ → ℕ → ℕ → Prop where
  | nil (x : ℕ) : Block x 0 1 0
  | even {x t a b} (hx : x%2=0) (h : Block (T x) t a b) : Block x (t+1) a (2*b)
  | odd {x t a b} (hx : x%2=1) (h : Block (T x) t a b) : Block x (t+1) (3*a) (a+2*b)

theorem exists_block (t x : ℕ) : ∃ a b, Block x t a b := by
  induction t generalizing x with
  | zero => exact ⟨1,0,.nil x⟩
  | succ t ih =>
    obtain ⟨a,b,h⟩ := ih (T x)
    by_cases he : x%2=0
    · exact ⟨a,2*b,.even he h⟩
    · exact ⟨3*a,a+2*b,.odd (by omega) h⟩

variable {x t a b : ℕ}

lemma coeff (h : Block x t a b) :
    a%2=1 ∧ b%2=x%2 ∨ a%2=1 ∧ t=0 := by
  induction h with
  | nil => right; decide
  | even hx _ ih => left; omega
  | odd hx _ ih => left; omega

lemma size (h : Block x t a b) : a+b ≤ 2^(2*t) := by
  induction h with
  | nil => decide
  | @even _ j _ _ _ _ ih =>
    rw [show 2*(j+1) = 2*j+2 by omega, pow_add]
    omega
  | @odd _ j _ _ _ _ ih =>
    rw [show 2*(j+1) = 2*j+2 by omega, pow_add]
    omega

theorem actual (h : Block x t a b) : 2^t * T^[t] x = a*x + b := by
  induction h with
  | nil => simp
  | @even x t a b hx _ ih =>
    rw [Function.iterate_succ_apply, pow_succ]
    have he : 2*T x = x := by unfold T; split <;> omega
    calc
      _ = 2*(2^t * T^[t] (T x)) := by ring
      _ = a*(2*T x) + 2*b := by rw [ih]; ring
      _ = _ := by rw [he]
  | @odd x t a b hx _ ih =>
    rw [Function.iterate_succ_apply, pow_succ]
    have he : 2*T x = 3*x+1 := by unfold T; split <;> omega
    calc
      _ = 2*(2^t * T^[t] (T x)) := by ring
      _ = a*(2*T x) + 2*b := by rw [ih]; ring
      _ = _ := by rw [he]; ring

lemma halves (n v : ℕ) : T^[n] (2^n*v) = v := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply, pow_succ, mul_comm (2^n), mul_assoc]
    have he (z : ℕ) : T (2*z) = z := by unfold T; split <;> omega
    rw [he, ih]

lemma follows (h : Block x t a b) {u v n : ℕ} (he : a*u+b=2^n*v) :
    T^[n] u ≤ v := by
  induction h generalizing n u with
  | nil =>
    simp only [one_mul, add_zero] at he
    rw [he, halves]
  | @even _ _ a b _ hh ih =>
    have ho : a%2=1 := by have := coeff hh; omega
    cases n with
    | zero =>
      simp only [pow_zero, one_mul, Function.iterate_zero_apply] at *
      exact le_trans (Nat.le_mul_of_pos_left _ (by omega : 0 < a)) (by omega)
    | succ n =>
      rw [pow_succ] at he
      have hu : u%2=0 := by
        have hm := congrArg (· % 2) he
        simp [Nat.add_mod, Nat.mul_mod, ho] at hm
        omega
      have ht : 2*T u = u := by unfold T; split <;> omega
      rw [Function.iterate_succ_apply]
      apply ih
      apply Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2)
      calc
        2 * (a*T u+b) = a*(2*T u)+2*b := by ring
        _ = _ := by rw [ht, he]; ring
  | @odd _ _ a b _ hh ih =>
    have ho : a%2=1 := by have := coeff hh; omega
    cases n with
    | zero =>
      simp only [pow_zero, one_mul, Function.iterate_zero_apply] at *
      exact le_trans (Nat.le_mul_of_pos_left _ (by omega : 0 < 3*a)) (by omega)
    | succ n =>
      rw [pow_succ] at he
      have hu : u%2=1 := by
        have hm := congrArg (· % 2) he
        simp [Nat.add_mod, Nat.mul_mod, ho] at hm
        omega
      have ht : 2*T u = 3*u+1 := by unfold T; split <;> omega
      rw [Function.iterate_succ_apply]
      apply ih
      apply Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2)
      calc
        2 * (a*T u+b) = 3*a*u+(a+2*b) := by
          rw [show 2 * (a*T u+b) = a*(2*T u)+2*b by ring, ht]; ring
        _ = _ := by rw [he]; ring

lemma cancel_odd {p q A C D : ℕ} (ha : A%2=1) (hc : C%2=1)
    (h : A*2^p+C*2^q=D*2^p) (hd : D%2=0) : A+C=D := by
  induction p generalizing q with
  | zero =>
    cases q with
    | zero => simpa using h
    | succ q => rw [pow_zero, pow_succ, ← mul_assoc] at h; omega
  | succ p ih =>
    cases q with
    | zero =>
      rw [pow_succ, pow_zero, ← mul_assoc, ← mul_assoc D] at h; omega
    | succ q =>
      rw [pow_succ, pow_succ, ← mul_assoc, ← mul_assoc C, ← mul_assoc D] at h
      exact ih (q:=q) (by omega)

theorem descent (h : Block x t a b) (ht : 0 < t) (hx : x%2=1)
    {u v p q s : ℕ} (hu : u%2=1) (hv : v ≤ u)
    (he : a*u*2^p + b*2^q = v*2^s) :
    ∃ n > 0, a*u+b = 2^n*v ∧ T^[n] u ≤ v := by
  have ha : a%2=1 := by have := coeff h; omega
  have hb : b%2=1 := by have := coeff h; omega
  have hpos : 0 < b*2^q := Nat.mul_pos (by omega) (by positivity)
  have hsp : p < s := by
    by_contra! hs
    have : v * 2^s ≤ a*u*2^p :=
      Nat.mul_le_mul (le_trans hv (Nat.le_mul_of_pos_left _ (by omega)))
        (Nat.pow_le_pow_right (by decide) hs)
    omega
  obtain ⟨l,hl⟩ : ∃ l, s=(l+1)+p := ⟨s-p-1, by omega⟩
  rw [hl, pow_add, ← mul_assoc v] at he
  have hu' : (a*u)%2=1 := by rw [Nat.mul_mod, ha, hu]
  have hd : (v*2^(l+1))%2=0 := by rw [pow_succ, ← mul_assoc]; omega
  have hz := cancel_odd hu' hb he hd
  rw [mul_comm v] at hz
  exact ⟨l+1, by omega, hz, follows h hz⟩

#print axioms descent
#print axioms actual
end Contact
