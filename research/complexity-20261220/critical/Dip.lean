import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
An exact one-dip test on the two relevant labels of the return of PR 249,
17b1d1406c5bc5d11a7b30b5a43cdf77fa536007, specialized to l = 63.
The compiler, incoming height hypotheses and ancestry are outside this file.
-/
namespace CriticalDip

def T (x : ℕ) := if x % 2 = 0 then x / 2 else (3*x+1)/2
def m (x : ℕ) := if x % 2 = 0 then 1 else 3

/-- The state and the numerator of its multiplier after j departures. -/
def run : ℕ → ℕ → ℕ × ℕ
  | 0, x => (x, 1)
  | j+1, x =>
    let r := run j (T x)
    (r.1, m x * r.2)

theorem steps (x : ℕ) : m x ≤ 3 ∧ m x*x ≤ 2*T x ∧ 2*T x ≤ m x*x+1 := by
  unfold T m
  split <;> omega

theorem liftOne (x z : ℕ) :
    m (x + 2*z) = m x ∧ T (x+2*z) = T x + m x*z := by
  unfold m T
  simp only [Nat.add_mul_mod_self_left]
  split <;> exact ⟨trivial, by omega⟩

theorem bounds (j x : ℕ) :
    (run j x).2 ≤ 3^j ∧ (run j x).2*x ≤ 2^j*(run j x).1 ∧
    2^j*(run j x).1 + 2^j ≤ (run j x).2*x + 3^j := by
  induction j generalizing x with
  | zero => simp [run]
  | succ j ih =>
    obtain ⟨a,b,c⟩ := ih (T x)
    obtain ⟨d,e,f⟩ := steps x
    simp only [run, pow_succ]
    refine ⟨?_, ?_, ?_⟩
    · exact (Nat.mul_le_mul d a).trans (Nat.mul_comm 3 (3^j) |>.le)
    · have h := Nat.mul_le_mul_left (run j (T x)).2 e
      nlinarith only [h,b]
    · have h := Nat.mul_le_mul_left (run j (T x)).2 f
      nlinarith only [h,c,a]

def A : ℕ :=
  849932899270361251649015882423701087735072054449786330494913882426441268649809

def lower : ℕ := 86100000
def upper : ℕ := 86800000

/-- The expected strict dip occurs on label 0 with 131 steps remaining. -/
def safe (i n p q : ℕ) : Bool :=
  if i = 0 ∧ n = 131 then
    decide (96*q < 100*lower*p ∧ 100*upper*p < 99*q)
  else decide (q < lower*p)

def check (i : ℕ) : ℕ → ℕ → ℕ → ℕ → Bool
  | 0, _, p, q => safe i 0 p q
  | n+1, x, p, q =>
    safe i (n+1) p q && check i n (T x) (p * m x) (q*2)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2500000 in
theorem rows : check 0 262 A 1 1 = true ∧ check 1 262 (A+1) 1 1 = true := by
  decide +kernel

theorem lift (i n x z p q : ℕ) :
    check i n (x+2^n*z) p q = check i n x p q := by
  induction n generalizing x z p q with
  | zero => rfl
  | succ n ih =>
    rw [pow_succ', Nat.mul_assoc, check, check, (liftOne x _).1, (liftOne x _).2,
        show m x * (2^n*z) = 2^n*(m x*z) by ring, ih]

theorem inspect (i n j x p q : ℕ) (ok : check i n x p q = true) (le : j ≤ n) :
    safe i (n-j) (p*(run j x).2) (q*2^j) = true := by
  induction j generalizing n x p q with
  | zero =>
    cases n <;> simp [check, run] at ok ⊢
    · exact ok
    · exact ok.1
  | succ j ih =>
    cases n with
    | zero => omega
    | succ n =>
      simp only [check, Bool.and_eq_true] at ok
      have h := ih n (T x) (p*m x) (q*2) ok.2 (by omega)
      simpa only [run, Nat.succ_sub_succ_eq_sub, pow_succ', Nat.mul_assoc] using h

/-- Actual heights on every date of either lifted readout row.
    The reference X is the launch before the program. -/
theorem dip (i z X Y j : ℕ) (hi : i = 0 ∨ i = 1)
    (row : Y = A+i+2^262*z) (large : 100*3^131 < X)
    (lo : lower*X ≤ Y) (up : Y ≤ upper*X) (hj : j ≤ 262) :
    if i = 0 ∧ j = 131 then
      96*X < 100*(run j Y).1 ∧ 100*(run j Y).1 < 99*X
    else X < (run j Y).1 := by
  have ok : check i 262 Y 1 1 = true := by
    rw [row, lift]
    rcases hi with h | h
    · rw [h, Nat.add_zero]
      exact rows.1
    · rw [h]
      exact rows.2
  have cert := inspect i 262 j Y 1 1 ok hj
  simp only [safe, Nat.one_mul, show (262-j = 131) ↔ (j = 131) by omega] at cert
  obtain ⟨_, lowBound, highBound⟩ := bounds j Y
  have hx : 0 < X := Nat.lt_of_le_of_lt (Nat.zero_le _) large
  have l := Nat.mul_le_mul_left (run j Y).2 lo
  split
  next h =>
    rw [if_pos h, decide_eq_true_eq] at cert
    have hx1 := Nat.mul_lt_mul_of_pos_right cert.1 hx
    have hx2 := Nat.mul_le_mul_right X cert.2
    have high := Nat.mul_le_mul_left (run j Y).2 up
    have hj' : 100*3^j < X := by rw [h.2]; exact large
    constructor
    · apply lt_of_mul_lt_mul_left' (a := 2^j)
      nlinarith only [hx1, l, lowBound]
    · apply lt_of_mul_lt_mul_left' (a := 2^j)
      nlinarith only [hx2, high, highBound, hj', Nat.zero_le (2^j)]
  next h =>
    rw [if_neg h, decide_eq_true_eq] at cert
    have hx1 := Nat.mul_lt_mul_of_pos_right cert hx
    apply lt_of_mul_lt_mul_left' (a := 2^j)
    nlinarith only [hx1, l, lowBound]

/-- Input anchor compatibility with the five-label return, and slack at
    both ends of the incoming height interval. -/
theorem compatibility :
    A + 90251439 = 2^194*33850530670824146497 ∧
    3^129*33850530670824146497 % 2^68 = 227173386544968089795 ∧
    lower^100 < 2^2636 ∧ 2^2637 < 86750000^100 := by
  decide +kernel

theorem runShift (j x z : ℕ) :
    run j (x+2^j*z) = ((run j x).1+(run j x).2*z,(run j x).2) := by
  induction j generalizing x z with
  | zero => simp [run]
  | succ j ih =>
    rw [pow_succ', Nat.mul_assoc, run, run, (liftOne x _).2, (liftOne x _).1,
        show m x * (2^j*z) = 2^j*(m x*z) by ring, ih]
    simp only [Nat.mul_assoc, Nat.mul_left_comm]

set_option maxRecDepth 8000 in
theorem residue :
    (run 104 (A+1)).1 % 3 = 2 ∧ (run 104 (A+1)).2 % 3 = 0 ∧
    2*upper*(run 104 (A+1)).2 < 3*2^104 := by
  decide +kernel

/-- The late branch already admits a smaller partner during the gate. -/
theorem forced (z X Y : ℕ)
    (row : Y = A+1+2^262*z) (large : 100*3^131 < X)
    (up : Y ≤ upper*X) :
    ∃ W : ℕ, 0 < W ∧ W < X ∧ T W = (run 104 Y).1 := by
  have shift : run 104 Y =
      ((run 104 (A+1)).1+(run 104 (A+1)).2*(2^158*z), (run 104 (A+1)).2) := by
    rw [row, show (262 : ℕ) = 104+158 by rfl, pow_add, Nat.mul_assoc, runShift]
  have mod3 : (run 104 Y).1 % 3 = 2 := by
    rw [shift]
    change ((run 104 (A+1)).1 + (run 104 (A+1)).2*(2^158*z)) % 3 = 2
    rw [Nat.add_mod, Nat.mul_mod, residue.1, residue.2.1, Nat.zero_mul,
      Nat.zero_mod, Nat.add_zero]
  have sz : 2*upper*(run 104 Y).2 < 3*2^104 := by
    rw [shift]
    exact residue.2.2
  have sm : 2*(run 104 Y).1 < 3*X := by
    have a := Nat.mul_le_mul_right X sz
    have b := Nat.mul_le_mul_left (run 104 Y).2 up
    have c := (bounds 104 Y).2.2
    have d : 2*3^104 < X :=
      Nat.lt_trans (by decide +kernel : 2*3^104 < 100*3^131) large
    apply lt_of_mul_lt_mul_left' (a := 2^104)
    nlinarith only [a,b,c,d]
  refine ⟨2*((run 104 Y).1/3)+1, by omega, by omega, ?_⟩
  unfold T
  split <;> omega

#print axioms rows
#print axioms compatibility
#print axioms dip
#print axioms forced
end CriticalDip
