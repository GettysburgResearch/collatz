import Sharp

/-!
# A low arrival on a binary lift forces a large centered grade deficit

This is the finite integer obstruction in VISIBILITY.md. It uses the
ordinary shortcut iterates from Window and the suffix bound from Sharp.
The fourth-power branch comparison is the one in PR229, OneBit.lean.
-/

set_option exponentiation.threshold 1024
namespace LiftVisibility
open OrdinaryWindow RoughObstruction

/-- The growth comparison at an input before reaching 1. -/
theorem away_step {x : ℕ} (hx : 1 < x) :
    (2*step x)^4 ≤ 2^(7*(x%2))*x^4 := by
  rw [affine_step]
  have h : x%2=0 ∨ x%2=1 := by omega
  rcases h with h | h
  · simp [h]
  · rw [h]
    have e : 3*(3^1*x+1) ≤ 10*x := by omega
    have e4 := Nat.pow_le_pow_left e 4
    rw [mul_pow, mul_pow 10] at e4
    omega

theorem away {x k : ℕ} (hx : ∀ i < k, 1 < run i x) :
    2^(4*k)*(run k x)^4 ≤ 2^(7*grade k x)*x^4 := by
  induction k generalizing x with
  | zero => simp [run,grade]
  | succ k ih =>
    have h := away_step (x:=x) (by simpa [run] using hx 0 (by omega))
    have p := ih (x:=step x) (fun i hi => by simpa [run] using hx (i+1) (by omega))
    rw [mul_pow] at h
    rw [run,grade,mul_add, mul_one, pow_add, mul_add 7, pow_add]
    calc
      _ = 2^4 * (2^(4*k)*(run k (step x))^4) := by ac_rfl
      _ ≤ 2^4 * (2^(7*grade k (step x))*(step x)^4) :=
        Nat.mul_le_mul_left _ p
      _ = 2^(7*grade k (step x))*(2^4*(step x)^4) := by ac_rfl
      _ ≤ 2^(7*grade k (step x))*(2^(7*(x%2))*x^4) :=
        Nat.mul_le_mul_left _ h
      _ = _ := by ac_rfl

theorem odd_bias {n k : ℕ} (hs : n^32 ≤ 2^k)
    (ha : ∀ i ≤ k, 1 < run i n) : 31*k ≤ 56*grade k n := by
  have p : 0 < (run k n)^4 := by have := ha k le_rfl; positivity
  have b := (Nat.le_mul_of_pos_right (2^(4*k)) p).trans
    (away (fun i hi => ha i hi.le))
  have c := Nat.pow_le_pow_left b 8
  rw [mul_pow,← pow_mul,← pow_mul,← pow_mul] at c
  have z := c.trans (Nat.mul_le_mul_left _ hs)
  rw [← pow_add] at z
  have t : 4*k*8 ≤ 7*grade k n*8+k := by
    by_contra! h
    exact (Nat.pow_lt_pow_right (by decide : 1 < 2) h).not_ge z
  omega

theorem cleared_log {q g k j z : ℕ}
    (h : 3^(g+q)*2^k ≤ 2^j*z) (hl : z^512 ≤ 2^k) :
    84*(g+q)*512 + 53*k*512 ≤ 53*j*512 + 53*k := by
  have e := Nat.pow_le_pow_left h 512
  rw [mul_pow, mul_pow] at e
  have e' := e.trans (Nat.mul_le_mul_left _ hl)
  rw [← pow_mul,← pow_mul,← pow_mul,← pow_add] at e'
  have d := Nat.pow_le_pow_left e' 53
  rw [mul_pow,← pow_mul,← pow_mul,← pow_mul] at d
  have r : 2^(84*((g+q)*512)) ≤ 3^((g+q)*512*53) := by
    rw [Nat.mul_comm _ 53, pow_mul 2, pow_mul 3]
    exact Nat.pow_le_pow_left (by decide : 2^84 ≤ 3^53) _
  have a := (Nat.mul_le_mul_right _ r).trans d
  rw [← pow_add] at a
  have t : 84*((g+q)*512)+k*512*53 ≤ (j*512+k)*53 := by
    by_contra! p
    exact (Nat.pow_lt_pow_right (by decide : 1 < 2) p).not_ge a
  omega

/-- When the tested lift has become small, some initial segment after
the forced prefix has centered deficit at least k/520 odd departures. -/
theorem lift_deficit {n k v t : ℕ}
    (hk : 0 < k) (hv : 2^k ≤ v) (hs : n^32 ≤ 2^k)
    (ha : ∀ i ≤ k, 1 < run i n)
    (ht : t ≤ 10*k) (hit : (run t (n+2^k*v))^512 ≤ 2^k) :
    ∃ j ≤ 9*k, t = k+j ∧
       520*grade j (run k (n+2^k*v)) + k ≤ 260*j := by
  have h : k ≤ t := by
    by_contra! u
    have hi : 2^k ≤ run t (n+2^k*v) := by
      apply Nat.le_of_mul_le_mul_left _ (by positivity : 0 < 2^t)
      calc
        _ ≤ 2^k*v := Nat.mul_le_mul
          (Nat.pow_le_pow_right (by decide) u.le) hv
        _ ≤ n+2^k*v := Nat.le_add_left _ _
        _ ≤ 3^(grade t (n+2^k*v)) * (n+2^k*v) :=
            Nat.le_mul_of_pos_left _ (by positivity)
        _ ≤ _ := lower _ _
    have z := (Nat.pow_le_pow_left hi 512).trans hit
    rw [← pow_mul] at z
    exact (Nat.pow_lt_pow_right (by decide : 1 < 2)
      (show k < k*512 by omega)).not_ge z
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le h
  refine ⟨j,by omega,rfl,?_⟩
  let y := run k (n+2^k*v)
  have hy : 3^(grade k n)*2^k ≤ y := by
    unfold y
    rw [(lift k n v).2.2]
    exact (Nat.mul_le_mul_left _ hv).trans (Nat.le_add_left _ _)
  have b : 3^(grade k n + grade j y)*2^k ≤ 2^j*run j y := by
    rw [pow_add, mul_comm (3^(grade k n)),mul_assoc]
    exact (Nat.mul_le_mul_left _ hy).trans (lower j y)
  rw [run_add] at hit
  have hh := cleared_log b hit
  have hg := odd_bias hs ha
  change 520*grade j y+k ≤ 260*j
  omega

/-- Records for the integer drop 41*j - 65*grade j have a small
absolute correction, since 3^41 ≤ 2^65. -/
theorem discrete_record {j y : ℕ}
    (hr : ∀ i ≤ j, 41*i + 65*grade j y ≤ 41*j + 65*grade i y) :
    2 * (2^j*run j y) ≤ 2 * (3^(grade j y)*y) + j * 2^j := by
  apply record_upper
  intro i hi
  have b := hr i hi
  have c := grade_add i (j-i) y
  rw [Nat.add_sub_of_le hi] at c
  let g := grade (j-i) (run i y)
  have p : 65*g ≤ 41*(j-i) := by unfold g; omega
  have e : (3^g)^41 ≤ (2^(j-i))^41 := by
    rw [← pow_mul,← pow_mul, mul_comm g, mul_comm (j-i), pow_mul]
    exact (Nat.pow_le_pow_left (by decide : 3^41 ≤ 2^65) g).trans
      (by rw [← pow_mul]; exact Nat.pow_le_pow_right (by decide) p)
  by_contra! z
  exact (Nat.pow_lt_pow_left z (by decide : 41 ≠ 0)).not_ge e

end LiftVisibility
#print axioms LiftVisibility.lift_deficit
#print axioms LiftVisibility.discrete_record
