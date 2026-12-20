import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-!
The arithmetic readout of a binary program for shortcut Collatz.
This file does not assume termination of any positive orbit.
It does not formalize the existence of the program compiler.
-/

namespace CollatzReadout

def T (x : ℤ) : ℤ := if x % 2 = 0 then x / 2 else (3*x + 1) / 2
def bit (x : ℤ) : ℕ := if x % 2 = 0 then 0 else 1
def mag (x : ℤ) : ℤ := if x < 0 then -x else x

def run (x : ℤ) : ℕ → ℤ
  | 0 => x
  | n+1 => T (run x n)

def count (x : ℤ) : ℕ → ℕ
  | 0 => 0
  | n+1 => count x n + bit (run x n)

lemma run_add (x : ℤ) (n j : ℕ) : run x (n+j) = run (run x n) j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [← Nat.add_assoc, run, run, ih]

lemma count_add (x : ℤ) (n j : ℕ) :
    count x (n+j) = count x n + count (run x n) j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [← Nat.add_assoc, count, count, ih, run_add, Nat.add_assoc]

lemma count_mono (x : ℤ) {j k : ℕ} (h : j ≤ k) : count x j ≤ count x k := by
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le h
  rw [count_add]
  omega

lemma count_le (x : ℤ) (n : ℕ) : count x n ≤ n := by
  induction n with
  | zero => exact le_rfl
  | succ n ih =>
    rw [count]
    unfold bit
    split <;> omega

lemma step_ne {x : ℤ} (hx : x ≠ 0) : T x ≠ 0 := by
  unfold T
  split <;> omega

lemma run_ne {x : ℤ} (hx : x ≠ 0) (n : ℕ) : run x n ≠ 0 := by
  induction n with
  | zero => exact hx
  | succ n ih => exact step_ne ih

lemma mag_step (x : ℤ) : 2 * mag (T x) ≤ 4 ^ bit x * mag x := by
  unfold T bit mag
  split_ifs <;> norm_num <;> omega

lemma mag_bound (x : ℤ) (n : ℕ) :
    2^n * mag (run x n) ≤ 4 ^ count x n * mag x := by
  induction n with
  | zero => simp [run, count]
  | succ n ih =>
    rw [run, count, pow_succ, pow_add]
    calc
      _ = 2^n * (2 * mag (T (run x n))) := by ring
      _ ≤ 2^n * (4 ^ bit (run x n) * mag (run x n)) :=
        mul_le_mul_of_nonneg_left (mag_step _) (by positivity)
      _ = 4 ^ bit (run x n) * (2^n * mag (run x n)) := by ring
      _ ≤ 4 ^ bit (run x n) * (4 ^ count x n * mag x) :=
        mul_le_mul_of_nonneg_left ih (by positivity)
      _ = _ := by ring

/-- Every nonzero signed residue this small forces many odd steps. -/
theorem signed_odd_count {x : ℤ} {m : ℕ} (hx : x ≠ 0)
    (hs : mag x ≤ (2:ℤ)^(2*m)) : 15*m ≤ count x (32*m) := by
  have hu := run_ne hx (32*m)
  have hlo : 1 ≤ mag (run x (32*m)) := by unfold mag; split <;> omega
  have hb : (2:ℤ)^(32*m) ≤ (2:ℤ)^(2*count x (32*m)+2*m) := by
    calc
      _ ≤ 2^(32*m) * mag (run x (32*m)) := by
        simpa using mul_le_mul_of_nonneg_left hlo (show (0:ℤ) ≤ 2^(32*m) by positivity)
      _ ≤ 4 ^ count x (32*m) * mag x := mag_bound _ _
      _ ≤ 4 ^ count x (32*m) * (2:ℤ)^(2*m) := mul_le_mul_of_nonneg_left hs (by positivity)
      _ = _ := by rw [pow_add, pow_mul (2:ℤ) 2 (count x (32*m)), show (2:ℤ)^2 = 4 by norm_num]
  by_contra h
  exact (not_lt_of_ge hb) (pow_lt_pow_right₀ (by norm_num) (by omega))

/-- One bit of agreement is spent per shortcut step. -/
lemma same_count (x a : ℤ) (n : ℕ) : count (x + 2^n * a) n = count x n := by
  induction n generalizing x a with
  | zero => rfl
  | succ n ih =>
    rw [pow_succ]
    have he : (x + 2^n * 2 * a) % 2 = x % 2 := by
      rw [show x + 2^n * 2 * a = x + 2 * (2^n * a) by ring]
      omega
    have hstep : T (x + 2^n * 2 * a) = T x + 2^n * (3^bit x * a) := by
      unfold T bit
      rw [he]
      split
      · simp only [pow_zero, one_mul]
        rw [show x + 2^n * 2 * a = x + 2 * (2^n * a) by ring]
        omega
      · simp only [pow_one]
        rw [show 3 * (x + 2^n * 2 * a) + 1 = 3*x+1+2*(2^n*(3*a)) by ring]
        omega
    rw [Nat.add_comm n 1, count_add, count_add]
    have hbit : bit (x + 2^n * 2 * a) = bit x := by unfold bit; rw [he]
    simp only [count, run, hstep, hbit, ih]

/-- Integer version of the two-sided affine estimate. -/
lemma sandwich (x : ℤ) (n : ℕ) :
    3 ^ count x n * x ≤ 2^n * run x n ∧
    2^n * run x n ≤ 3 ^ count x n * x + 3^n - 2^n := by
  induction n with
  | zero => simp [run, count]
  | succ n ih =>
    obtain ⟨lo,hi⟩ := ih
    rw [run, count, pow_succ, pow_succ]
    have hpow : (2:ℤ)^n ≤ 3^n := pow_le_pow_left₀ (by norm_num) (by norm_num) _
    by_cases hb : run x n % 2 = 0
    · have he : 2 * T (run x n) = run x n := by simp [T,hb]; omega
      have hn : (0:ℤ) < 2^n := by positivity
      rw [show bit (run x n) = 0 by simp [bit,hb], Nat.add_zero, mul_assoc, he]
      constructor <;> linarith
    · have he : 2 * T (run x n) = 3 * run x n + 1 := by simp [T,hb]; omega
      rw [show bit (run x n) = 1 by simp [bit,hb], pow_succ, mul_assoc (2^n) 2, he]
      have hn : (0:ℤ) < 2^n := by positivity
      constructor <;> linarith


lemma above {x : ℤ} {n : ℕ} (hx : 0 < x)
    (h : (2:ℤ)^n < 3 ^ count x n) : x < run x n :=
  lt_of_mul_lt_mul_left
    ((mul_lt_mul_of_pos_right h hx).trans_le (sandwich x n).1)
    (by positivity)

lemma twenty (n : ℕ) (hn : 11 ≤ n) : 20 * (3:ℤ)^n ≤ 2^n * 2^n := by
  induction n,hn using Nat.le_induction with
  | base => norm_num
  | succ n _ ih =>
    rw [pow_succ, pow_succ]
    have hp : (0:ℤ) < 3^n := by positivity
    linarith

lemma count_start {x : ℤ} {i r : ℕ} (hr : count x r = r) (hi : i ≤ r) :
    count x i = i := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hi
  rw [count_add] at hr
  have := count_le (run x i) j
  have := count_le x i
  omega

/-- Bounds sufficient to price the initial run. -/
structure Budget (x : ℤ) (r m s : ℕ) : Prop where
  hm : 1 ≤ m
  hs : s ≤ m
  scale : (2:ℤ)^(r+m+32*m) ≤ x
  low : (2:ℤ)^(r+m+32*m) < 2*3^(r+s)
  high : 4*(3:ℤ)^(r+s) < 3*2^(r+m+32*m)
  climb : count x r = r
  middle : r+s ≤ count x (r+m)

variable {x : ℤ} {r m s : ℕ}

lemma Budget.positive (h : Budget x r m s) : 0 < x :=
  lt_of_lt_of_le (by positivity) h.scale

lemma Budget.reserve (h : Budget x r m s) : (2:ℤ)^(r+m) < 3^r := by
  have hlo := h.low
  rw [pow_add (2:ℤ) (r+m), pow_add (3:ℤ)] at hlo
  have ht : 2 * (3:ℤ)^s ≤ 2^(32*m) := by
    calc
      _ ≤ 2 * (4:ℤ)^s := mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (by norm_num) (by norm_num) _) (by norm_num)
      _ = (2:ℤ)^(2*s+1) := by rw [pow_succ, pow_mul (2:ℤ) 2]; norm_num; ring
      _ ≤ _ := pow_le_pow_right₀ (by norm_num) (by have := h.hm; have := h.hs; omega)
  apply lt_of_mul_lt_mul_right _ (show (0:ℤ) ≤ 2^(32*m) by positivity)
  linarith only [hlo, mul_le_mul_of_nonneg_left ht (show (0:ℤ) ≤ 3^r by positivity)]

theorem noEarly (h : Budget x r m s) {i : ℕ} (hi : 0 < i) (ht : i < r+m+32*m) :
    x < run x i := by
  apply above h.positive
  by_cases hc : i ≤ r
  · rw [count_start h.climb hc]
    exact pow_lt_pow_left₀ (by norm_num) (by norm_num) (by omega)
  by_cases hb : i ≤ r+m
  · have hm := count_mono x (show r ≤ i by omega)
    rw [h.climb] at hm
    exact (pow_le_pow_right₀ (by norm_num : (1:ℤ) ≤ 2) hb).trans_lt
      (h.reserve.trans_le (pow_le_pow_right₀ (by norm_num) hm))
  have hmid := h.middle.trans (count_mono x (show r+m ≤ i by omega))
  have hw : (2:ℤ)^(i+1) ≤ 2^(r+m+32*m) :=
    pow_le_pow_right₀ (by norm_num) ht
  rw [pow_succ] at hw
  exact lt_of_lt_of_le (by linarith only [hw, h.low] : (2:ℤ)^i < 3^(r+s))
      (pow_le_pow_right₀ (by norm_num) hmid)


/-- The acceptance branch really crosses at the final date. -/
theorem accept (h : Budget x r m s) (hy : count x (r+m+32*m) = r+s) :
    (∀ i, 0 < i → i < r+m+32*m → x < run x i) ∧
    x < 2 * run x (r+m+32*m) ∧ 5 * run x (r+m+32*m) < 4*x := by
  refine ⟨fun _ hi ht => noEarly h hi ht, ?_, ?_⟩
  · have hb := (sandwich x (r+m+32*m)).1
    rw [hy] at hb
    apply lt_of_mul_lt_mul_left _ (show (0:ℤ) ≤ 2^(r+m+32*m) by positivity)
    linarith only [hb, mul_lt_mul_of_pos_right h.low h.positive]
  · have hb := (sandwich x (r+m+32*m)).2
    rw [hy] at hb
    have hh := twenty (r+m+32*m) (by have := h.hm; omega)
    have hm := mul_le_mul_of_nonneg_left h.scale (show (0:ℤ) ≤ 2^(r+m+32*m) by positivity)
    have ho : (0:ℤ) < 2^(r+m+32*m) := by positivity
    apply lt_of_mul_lt_mul_left _ ho.le
    linarith only [hb, hh, hm, ho, mul_lt_mul_of_pos_right h.high h.positive]

lemma growPower (hm : 1 ≤ m) : (2:ℤ)^(22*m) * 2 < 3^(15*m) := by
  have h1 : (2:ℤ)^(22*m+1) ≤ 2^(23*m) :=
    pow_le_pow_right₀ (by norm_num) (by omega)
  rw [pow_succ] at h1
  apply h1.trans_lt
  rw [pow_mul, pow_mul]
  exact pow_lt_pow_left₀ (by norm_num) (by positivity) (by omega)

/-- Rejection leaves at least 22m further shortcuts above the launch. -/
theorem reject (h : Budget x r m s) (hn : r+s+15*m ≤ count x (r+m+32*m)) :
    (2:ℤ)^(22*m)*x < run x (r+m+32*m) ∧
    ∀ i, 0 < i → i ≤ r+m+32*m+22*m → x < run x i := by
  have hratio : (2:ℤ)^(r+m+32*m) * 2^(22*m) < 3^count x (r+m+32*m) := by
    apply lt_of_lt_of_le _ (pow_le_pow_right₀ (by norm_num : (1:ℤ) ≤ 3) hn)
    rw [pow_add (3:ℤ) (r+s)]
    have h1 := mul_lt_mul_of_pos_right h.low (show (0:ℤ) < 2^(22*m) by positivity)
    have h2 := mul_lt_mul_of_pos_left (growPower h.hm) (show (0:ℤ) < 3^(r+s) by positivity)
    linarith only [h1,h2]
  have hfar : (2:ℤ)^(22*m)*x < run x (r+m+32*m) := by
    apply lt_of_mul_lt_mul_left _ (show (0:ℤ) ≤ 2^(r+m+32*m) by positivity)
    rw [← mul_assoc]
    exact (mul_lt_mul_of_pos_right hratio h.positive).trans_le (sandwich x _).1
  refine ⟨hfar, ?_⟩
  intro i hi hmax
  by_cases he : i < r+m+32*m
  · exact noEarly h hi he
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le (show r+m+32*m ≤ i by omega)
  have hj : j ≤ 22*m := by omega
  have hpos : 0 < run x (r+m+32*m) :=
    lt_trans (mul_pos (by positivity) h.positive) hfar
  have hpow := one_le_pow₀ (show (1:ℤ) ≤ 3 by norm_num) (n := count (run x (r+m+32*m)) j)
  rw [run_add]
  apply lt_of_mul_lt_mul_left _ (show (0:ℤ) ≤ 2^j by positivity)
  apply lt_of_lt_of_le _ (sandwich (run x (r+m+32*m)) j).1
  apply lt_of_lt_of_le _ (le_mul_of_one_le_left hpos.le hpow)
  exact (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num : (1:ℤ) ≤ 2) hj)
     h.positive.le).trans_lt hfar


lemma count_zero (n : ℕ) : count 0 n = 0 := by
  have hr : ∀ j, run 0 j = 0 := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih => simp [run, ih, T]
  induction n with
  | zero => rfl
  | succ n ih => simp [count, hr, bit, ih]

theorem initial_ones (r : ℕ) (q : ℤ) :
    run (2^r*q-1) r = 3^r*q-1 ∧ count (2^r*q-1) r = r := by
  induction r generalizing q with
  | zero => simp [run, count]
  | succ r ih =>
    let a : ℤ := 2^r * 2 * q - 1
    have ha : a = 2 * (2^r * q) - 1 := by unfold a; ring
    have hp : a % 2 ≠ 0 := by omega
    have hb : bit a = 1 := by simp [bit,hp]
    have he : T a = 2^r*(3*q)-1 := by
      unfold T
      rw [if_neg hp]
      have hz : 3*a+1=2*(2^r*(3*q)-1) := by rw [ha]; ring
      omega
    have hrun : run a 1 = 2^r*(3*q)-1 := he
    have hc : count a 1 = 1 := by simp [count,run,hb]
    have h1 : run a (1+r) = 3^(r+1)*q-1 := by
      rw [run_add, hrun, (ih (3*q)).1, pow_succ]
      ring
    have h2 : count a (1+r) = r+1 := by
      rw [count_add, hc, hrun, (ih (3*q)).2, Nat.add_comm]
    rw [pow_succ (2:ℤ)]
    exact ⟨by rw [Nat.add_comm r 1] at *; exact h1, by
      have h := h2
      rw [Nat.add_comm 1 r] at h
      exact h⟩

/-- The least exponent at which the fixed guard is met prices the seed. -/
theorem price (m s : ℕ) (hm : 1 ≤ m) (hs : s ≤ m) :
    ∃ r : ℕ, r ≤ 2 * (m+32*m) ∧
       (2:ℤ)^(r+m+32*m) < 2*3^(r+s) ∧ 4*(3:ℤ)^(r+s) < 3*2^(r+m+32*m) := by
  let P (r : ℕ) := (2:ℤ)^(r+m+32*m) < 2*3^(r+s)
  have h0 : (3:ℤ)^s ≤ 4^m :=
    (pow_le_pow_right₀ (by norm_num : (1:ℤ) ≤ 3) hs).trans
      (pow_le_pow_left₀ (by norm_num) (by norm_num) m)
  have h1 : ¬ P 0 := by
    dsimp [P]
    have he : 2 * (4:ℤ)^m ≤ 2^(m+32*m) := by
      calc
        _ = (2:ℤ)^(2*m+1) := by rw [pow_succ, pow_mul (2:ℤ) 2 m, show (2:ℤ)^2 = 4 by norm_num]; ring
        _ ≤ _ := pow_le_pow_right₀ (by norm_num) (by omega)
    simp only [zero_add]
    omega
  have h2 : P (2*(m+32*m)) := by
    unfold P
    have hle : (2:ℤ)^(2*(m+32*m)+m+32*m) ≤ 3^(2*(m+32*m)+s) := by
      apply le_trans _ (pow_le_pow_right₀ (by norm_num : (1:ℤ) ≤ 3)
        (show 2*(m+32*m) ≤ 2*(m+32*m)+s by omega))
      rw [show 2*(m+32*m)+m+32*m=3*(m+32*m) by omega, pow_mul (2:ℤ) 3, pow_mul (3:ℤ) 2]
      exact pow_le_pow_left₀ (by norm_num) (by norm_num) _
    linarith only [hle, show (0:ℤ) < 3^(2*(m+32*m)+s) by positivity]
  have he : ∃ r, P r := ⟨_, h2⟩
  let r := Nat.find he
  have hr : P r := Nat.find_spec he
  have hp : r ≠ 0 := fun hz => h1 (hz ▸ hr)
  have prev : ¬ P (r-1) := Nat.find_min he (by change r-1 < r; omega)
  have hn : 2 * (3:ℤ)^(r-1+s) < 2^(r-1+m+32*m) := by
    have hweak : 2 * (3:ℤ)^(r-1+s) ≤ 2^(r-1+m+32*m) := le_of_not_gt prev
    have hg : (3:ℤ)^(r-1+s) % 2 = 1 := by
      generalize r-1+s = j
      induction j with
      | zero => norm_num
      | succ j ih => rw [pow_succ]; omega
    have hv : r-1+m+32*m = (r-1+m+32*m-2)+2 := by omega
    have h4 : (2:ℤ)^(r-1+m+32*m) % 4 = 0 := by
      rw [hv, pow_add,show (2:ℤ)^2 = 4 by norm_num]
      omega
    omega
  refine ⟨r,Nat.find_min' he h2,hr,?_⟩
  rw [show r+s=r-1+s+1 by omega, show r+m+32*m=r-1+m+32*m+1 by omega,
      pow_succ, pow_succ]
  linarith only [hn]

/-- Only the word compiler's terminal residue is used in this step. -/
theorem readout (h : Budget x r m s) :
    ((count x (r+m) = r+s ∧ (2:ℤ)^(32*m) ∣ run x (r+m)) →
      (∀ i, 0 < i → i < r+m+32*m → x < run x i) ∧
       x < 2 * run x (r+m+32*m) ∧ 5 * run x (r+m+32*m) < 4*x) ∧
    ((∃ z : ℤ, z ≠ 0 ∧ mag z ≤ (2:ℤ)^(2*m) ∧ (2:ℤ)^(32*m) ∣ run x (r+m) - z) →
       (2:ℤ)^(22*m) * x < run x (r+m+32*m) ∧
       ∀ i, 0 < i → i ≤ r+m+32*m+22*m → x < run x i) := by
  constructor
  · rintro ⟨hc, a, ha⟩
    apply accept h
    have hq := same_count 0 a (32*m)
    rw [zero_add, count_zero] at hq
    rw [count_add, hc, ha, hq, Nat.add_zero]
  · rintro ⟨z, hz, hm, a, ha⟩
    apply reject h
    have hr : run x (r+m) = z + 2^(32*m) * a := by linarith only [ha]
    rw [count_add, hr, same_count]
    exact Nat.add_le_add h.middle (signed_odd_count hz hm)

#print axioms signed_odd_count
#print axioms initial_ones
#print axioms price
#print axioms readout

end CollatzReadout
