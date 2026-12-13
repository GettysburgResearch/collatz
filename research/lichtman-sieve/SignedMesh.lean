import Std

/-!
Arithmetic of the signed mesh in SIGNED_MESH.md. The denominator
is assigned, so common powers of three need not be removed.
-/

namespace SignedMesh

def part (x : Int) : Int :=
  if x = 0 then 0 else if x % 2 = 0 then part (x / 2) else x
termination_by x.natAbs
decreasing_by omega

theorem part_zero : part 0 = 0 := by rw [part]; simp

theorem part_three (x : Int) : part (3 * x) = 3 * part x := by
  induction x using part.induct with
  | case2 x hx h2 ih =>
      rw [part.eq_def (3 * x), ite_eq_right (by omega), ite_eq_left (by omega)]
      rw [part.eq_def x, ite_eq_right hx, ite_eq_left h2, show 3 * x / 2 = 3 * (x / 2) by omega]
      exact ih
  | case3 x hx h2 =>
      rw [part.eq_def (3 * x), ite_eq_right (by omega), ite_eq_right (by omega)]
      rw [part.eq_def x, ite_eq_right hx, ite_eq_right h2]
  | case1 =>
      simp [part_zero]



def S (y : Int) : Int := if y = 0 then 0 else part (3*y+1)

def clear : Nat → Int → Int
  | 0, p => p
  | r+1, p => if p = 0 then 0 else clear r (part (p + 3^r))

def run (j : Nat) (y : Int) : Int :=
  match j with
  | 0 => y
  | i+1 => S (run i y)

theorem S_zero : S 0 = 0 := by simp [S]

theorem clear_zero (r : Nat) : clear r 0 = 0 := by cases r <;> simp [clear]

theorem one_trit (r : Nat) (p : Int) :
    clear (r+1) (3*p) = S (clear r p) := by
  induction r generalizing p with
  | zero =>
    by_cases h : p = 0
    · simp [h, S_zero, clear_zero]
    · rw [clear.eq_2, ite_eq_right (by omega), clear, clear, S, ite_eq_right h]
      simp
  | succ r ih =>
    by_cases h : p = 0
    · simp [h, S_zero, clear_zero]
    · rw [clear.eq_2, ite_eq_right (by omega), clear.eq_2 p, ite_eq_right h]
      rw [Int.pow_succ', ← Int.mul_add, part_three, ih]

theorem trit_shift (r j : Nat) (p : Int) :
    clear (r+j) (3^j*p) = run j (clear r p) := by
  induction j with
  | zero => simp [run]
  | succ j ih =>
    rw [← Nat.add_assoc, Int.pow_succ', Int.mul_assoc, one_trit, ih, run]

/-- Four times the capped gap deficit on positive odd inputs. -/
def cost (x : Int) : Int :=
  if x ≤ 0 then 0 else
    if (3*x+1)%8 = 0 then -4 else if (3*x+1)%4 = 0 then 0 else 4

theorem cost_bd (x : Int) : -4 ≤ cost x ∧ cost x ≤ 4 := by
  unfold cost
  repeat' first | split | omega

def total (x : Int) : Nat → Int
  | 0 => 0
  | n+1 => total x n + cost (run n x)

def mark (n : Nat) (x : Int) : Int := max 0 (min n (total x n))

theorem mark_range (n : Nat) (x : Int) : 0 ≤ mark n x ∧ mark n x ≤ n := by
  unfold mark
  omega

theorem run_step (n : Nat) (x : Int) : run n (S x) = run (n+1) x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [run.eq_2, run.eq_2 x, ih]

theorem total_diff (n : Nat) (x : Int) :
    total (S x) n - total x n = cost (run n x) - cost x := by
  induction n with
  | zero => simp [total, run]
  | succ n ih =>
    rw [total, total, run_step]
    omega

theorem one_step_bound (n : Nat) (x : Int) :
    -8 ≤ mark n (S x) - mark n x ∧ mark n (S x) - mark n x ≤ 8 := by
  have := total_diff n x
  have hx := cost_bd x
  have hy := cost_bd (run n x)
  unfold mark
  omega

theorem uniform_difference (n j : Nat) (x : Int) :
    -8*j ≤ mark n (run j x) - mark n x ∧ mark n (run j x) - mark n x ≤ 8*j := by
  induction j with
  | zero => simp [run]
  | succ j ih =>
    rw [run]
    have h := one_step_bound n (run j x)
    omega

/-- Integer numerator of the uniform sieve error, including early zeros. -/
theorem on_divisible_inputs (n r j : Nat) (p : Int) :
    let err := mark n (clear (r+j) (3^j*p)) - mark n (clear r p);
    -8*j ≤ err ∧ err ≤ 8*j := by
  rw [trit_shift]
  exact uniform_difference n j _


theorem part_pos (x : Int) (h : 0 < x) :
    0 < part x ∧ part x % 2 = 1 ∧ part x ≤ x := by
  induction x using part.induct with
  | case1 => omega
  | case2 x hx h2 ih =>
    rw [part.eq_def, ite_eq_right hx, ite_eq_left h2]
    have := ih (by omega)
    omega
  | case3 x hx h2 =>
    rw [part.eq_def, ite_eq_right hx, ite_eq_right h2]
    omega

theorem part_nonpos (x : Int) (h : x ≤ 0) : part x ≤ 0 := by
  induction x using part.induct with
  | case1 => exact Int.le_of_eq part_zero
  | case2 x hx h2 ih =>
    rw [part.eq_def, ite_eq_right hx, ite_eq_left h2]
    exact ih (by omega)
  | case3 x hx h2 =>
    rw [part.eq_def, ite_eq_right hx, ite_eq_right h2]
    exact h

theorem mark_nonpos (x : Int) (hx : x ≤ 0) (n : Nat) : mark n x = 0 := by
  have hr (j : Nat) : run j x ≤ 0 := by
    induction j with
    | zero => exact hx
    | succ j ih =>
      rw [run, S]
      split
      · omega
      · exact part_nonpos _ (by omega)
  have ht : total x n = 0 := by
    induction n with
    | zero => rfl
    | succ i ih =>
      rw [total, ih, cost, ite_eq_left (hr _)]
      rfl
  unfold mark
  omega

def penalty (x : Int) : Nat :=
  if (3*x+1)%8 = 0 then 3 else if (3*x+1)%4 = 0 then 2 else 1

theorem step (x : Int) (hp : 0 < x) (ho : x%2 = 1) :
    0 < S x ∧ S x % 2 = 1 ∧ 2^penalty x*S x ≤ 3*x+1 := by
  rw [S, ite_eq_right (by omega)]
  have h := part_pos (3*x+1) (by omega)
  refine ⟨h.1,h.2.1,?_⟩
  rw [part.eq_def (3*x+1), ite_eq_right (by omega), ite_eq_left (by omega)]
  unfold penalty
  split
  · rw [part.eq_def, ite_eq_right (by omega), ite_eq_left (by omega)]
    rw [part.eq_def, ite_eq_right (by omega), ite_eq_left (by omega)]
    have := part_pos ((3*x+1)/2/2/2) (by omega)
    omega
  · split
    · rw [part.eq_def, ite_eq_right (by omega), ite_eq_left (by omega)]
      have := part_pos ((3*x+1)/2/2) (by omega)
      omega
    · have := part_pos ((3*x+1)/2) (by omega)
      omega

def score (x : Int) : Nat → Nat
  | 0 => 0
  | n+1 => score x n + penalty (run n x)

theorem run_pos (x : Int) (hp : 0 < x) (ho : x%2 = 1) (n : Nat) :
    0 < run n x ∧ run n x % 2 = 1 := by
  induction n with
  | zero => exact ⟨hp,ho⟩
  | succ i ih =>
    have ht := step _ ih.1 ih.2
    exact ⟨ht.1, ht.2.1⟩

theorem total_penalty (x : Int) (hp : 0 < x) (ho : x%2 = 1) (n : Nat) :
    total x n = 8*n - 4*score x n := by
  induction n with
  | zero => simp [total, score]
  | succ i ih =>
    have hv := run_pos _ hp ho i
    rw [total, score, ih, cost, ite_eq_right (by omega)]
    unfold penalty
    split <;> (try split) <;> omega


theorem escapes_bound (x : Int) (hp : 0 < x) (ho : x%2 = 1)
    (he : ∀ i, run i x ≠ 1) (n : Nat) :
    3^n * 2^score x n * run n x ≤ 10^n * x := by
  induction n with
  | zero => simp [score, run]
  | succ i ih =>
    have hv := run_pos _ hp ho i
    have hh := he i
    have ht := step _ hv.1 hv.2
    have hi : 3 * (2^penalty (run i x) * S (run i x)) ≤ 10 * run i x := by
      omega
    have nz : 0 ≤ (3:Int)^i * 2^score x i :=
      Int.mul_nonneg (Int.pow_nonneg (by decide)) (Int.pow_nonneg (by decide))
    rw [run, score, Int.pow_add 2, Int.pow_succ' 3, Int.pow_succ' 10]
    calc
      _ = 3^i*2^score x i*(3*(2^penalty (run i x)*S (run i x))) := by ac_rfl
      _ ≤ 3^i*2^score x i*(10*run i x) := Int.mul_le_mul_of_nonneg_left hi nz
      _ = 10*(3^i*2^score x i*run i x) := by ac_rfl
      _ ≤ 10*(10^i*x) := Int.mul_le_mul_of_nonneg_left ih (by decide)
      _ = _ := by ac_rfl

private theorem pow_base_mono {x y : Int} (hz : 0 ≤ x) (h : x ≤ y) (n : Nat) :
    x^n ≤ y^n := by
  induction n with
  | zero => simp
  | succ i ih =>
    rw [Int.pow_succ, Int.pow_succ]
    exact Int.le_trans (Int.mul_le_mul_of_nonneg_right ih hz)
      (Int.mul_le_mul_of_nonneg_left h (Int.pow_nonneg (by omega)))

private theorem two_mono (a b : Nat) (h : a ≤ b) : (2:Int)^a ≤ 2^b := by
  have hk : b = (b-a)+a := by omega
  conv => rhs; rw [hk, Int.pow_add]
  have hp : 0 < (2:Int)^(b-a) := Int.pow_pos (by decide)
  have he := Int.mul_le_mul_of_nonneg_right (show (1:Int) ≤ 2^(b-a) by omega)
    (Int.pow_nonneg (m:=a) (show (0:Int) ≤ 2 by decide))
  rwa [Int.one_mul] at he

private theorem separation (n : Nat) :
    ((n:Int)+100)*10000^n ≤ 100*10368^n := by
  induction n with
  | zero => decide
  | succ i ih =>
    rw [Int.pow_succ, Int.pow_succ, Int.natCast_add, Int.natCast_one,
      Int.add_mul, Int.add_mul]
    rw [Int.add_mul] at ih
    have hn : (0:Int) ≤ (i:Int)*10000^i :=
      Int.mul_nonneg (by omega) (Int.pow_nonneg (by decide))
    simp only [← Int.mul_assoc, Int.one_mul] at *
    have hp : (0:Int) ≤ 10000^i := Int.pow_nonneg (by decide)
    omega


/-- If the path avoids 1, the numerator of the clipped mark is N
once N is at least 100 times the fourth power of the input. -/
theorem full_mark (x : Int) (hp : 0 < x) (ho : x%2 = 1)
    (he : ∀ i, run i x ≠ 1) (n : Nat) (hn : 100*x^4 ≤ (n:Int)) :
    mark n x = n := by
  have ht := total_penalty x hp ho n
  suffices h : 4*score x n ≤ 7*n by unfold mark; omega
  apply Classical.byContradiction
  intro h
  have hl : 7*n ≤ 4*score x n := by omega
  have h1 := escapes_bound x hp ho he n
  have h2 : (3:Int)^n*2^score x n ≤ 10^n*x := by
    have hr := run_pos x hp ho n
    have hh := Int.mul_le_mul_of_nonneg_left (show (1:Int) ≤ run n x by omega)
      (Int.mul_nonneg (Int.pow_nonneg (m:=n) (show (0:Int) ≤ 3 by decide))
        (Int.pow_nonneg (m:=score x n) (show (0:Int) ≤ 2 by decide)))
    rw [Int.mul_one] at hh
    exact Int.le_trans hh h1
  have h3 := pow_base_mono (Int.mul_nonneg (Int.pow_nonneg (by decide))
    (Int.pow_nonneg (by decide))) h2 4
  rw [Int.mul_pow, Int.mul_pow, ← Int.pow_mul, ← Int.pow_mul, ← Int.pow_mul] at h3
  have h4 := two_mono _ (score x n * 4) (show 7*n ≤ _ by omega)
  have h5 := Int.le_trans (Int.mul_le_mul_of_nonneg_left h4
      (Int.pow_nonneg (m:=n*4) (show (0:Int) ≤ 3 by decide))) h3
  rw [Nat.mul_comm n 4, Int.pow_mul, Int.pow_mul, Int.pow_mul, ← Int.mul_pow] at h5
  change (10368:Int)^n ≤ 10000^n * x^4 at h5
  have bound := Int.le_trans (separation n)
    (Int.mul_le_mul_of_nonneg_left h5 (show (0:Int) ≤ 100 by decide))
  rw [show 100 * ((10000:Int)^n * x^4) = 10000^n*(100*x^4) by ac_rfl,
    Int.mul_comm ((n:Int)+100)] at bound
  have bad := Int.le_of_mul_le_mul_left bound (Int.pow_pos (by decide))
  omega

theorem reached_mark (x : Int) (j : Nat) (hit : run j x = 1) (n : Nat) :
    mark n x ≤ 8*j := by
  have fix (i : Nat) : run i 1 = 1 := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [run, ih]
      decide +kernel
  have ht : total 1 n = 0 := by
    induction n with
    | zero => rfl
    | succ i ih => rw [total, ih, fix]; decide
  have hm : mark n 1 = 0 := by
    unfold mark
    omega
  have h := uniform_difference n j x
  rw [hit, hm] at h
  omega

end SignedMesh

namespace SignedMesh

/-! Signed inverse paths for the tangent digits in TANGENTS.md. -/

theorem part_double (m : Int) : part (2*m) = part m := by
  by_cases h : m = 0
  · simp [h]
  · rw [part.eq_def, ite_eq_right (by omega), ite_eq_left (by omega)]
    rw [show 2*m/2 = m by omega]

theorem part_pow_two (g : Nat) (m : Int) : part (2^g*m) = part m := by
  induction g with
  | zero => simp
  | succ n ih => rw [Int.pow_succ', Int.mul_assoc, part_double, ih]

theorem part_odd (m : Int) (ho : m % 2 = 1) : part m = m := by
  rw [part.eq_def, ite_eq_right (by omega), ite_eq_right (by omega)]

theorem three_pow_odd (d : Nat) : (3:Int)^d % 2 = 1 := by
  induction d with
  | zero => decide
  | succ n ih => rw [Int.pow_succ]; omega

theorem clear_lift (d : Nat) (m : Int) :
    clear (d+1) (2*m-3^d) = clear d (part m) := by
  have h := three_pow_odd d
  rw [clear, ite_eq_right (by omega), Int.sub_add_cancel, part_double]

def lift (d : Nat) (y : Int) := 2^d*(y+1)-3^d

theorem lift_zero (y : Int) : lift 0 y = y := by
  simp [lift]

theorem lift_step (d : Nat) (y : Int) :
    lift (d+1) y = 2 * lift d y - 3^d := by
  unfold lift
  rw [Int.pow_succ', Int.pow_succ, Int.mul_assoc, Int.mul_sub]
  omega

theorem lift_odd (d : Nat) (y : Int) (ho : y%2 = 1) :
    lift d y % 2 = 1 := by
  cases d with
  | zero => rw [lift_zero]; exact ho
  | succ n => rw [lift_step]; have := three_pow_odd n; omega

theorem lift_clear (d : Nat) (y : Int) (ho : y%2 = 1) :
    clear d (lift d y) = y := by
  induction d with
  | zero => rw [lift_zero, clear]
  | succ n ih => rw [lift_step, clear_lift, part_odd _ (lift_odd n y ho), ih]

theorem two_three_growth (d : Nat) :
    ((d:Int)+2)*2^d ≤ 2*3^d := by
  induction d with
  | zero => decide
  | succ n ih =>
    have h : 2 * (2:Int)^n ≤ 2 * 3^n :=
      Int.le_trans (Int.mul_le_mul_of_nonneg_right (by omega) (Int.pow_nonneg (by decide))) ih
    rw [Int.pow_succ, Int.pow_succ, show ((n+1:Nat):Int) = n + 1 by omega,
      show ((n:Int)+1+2) = (n+2)+1 by omega,
      ← Int.mul_assoc, Int.add_mul, Int.one_mul]
    omega

theorem lift_negative (d : Nat) (y : Int) (hd : 2*y < d) :
    lift d y < 0 := by
  have h := Int.mul_lt_mul_of_pos_right (show 2*(y+1) < d+2 by omega)
    (Int.pow_pos (m:=d) (show (0:Int) < 2 by decide))
  rw [Int.mul_assoc, Int.mul_comm (y+1)] at h
  have := two_three_growth d
  unfold lift
  omega

theorem all_large_depths (d : Nat) (y : Int) (ho : y%2 = 1) (hd : 2*y < d) :
    ∃ N : Int, 0 < N ∧ N%2 = 1 ∧ clear d (-N) = y := by
  refine ⟨-lift d y, ?_, ?_, ?_⟩
  · have := lift_negative d y hd
    omega
  · have := lift_odd d y ho
    omega
  · rw [Int.neg_neg, lift_clear d y ho]

theorem accumulating_lift (d g : Nat) (N : Int) (ho : N%2 = 1) :
    clear (d+1) (-(2^(g+1)*N + 3^d)) = clear d (-N) := by
  rw [show -(2^(g+1)*N + 3^d) = 2*(2^g*(-N))-3^d by
    rw [Int.pow_succ', Int.mul_assoc, Int.mul_neg, Int.mul_neg]; omega]
  rw [clear_lift, part_pow_two, part_odd _ (by omega)]

end SignedMesh

namespace SignedMesh

/-! Reverse gap words and the exact first-passage cut in HARMONIC.md.
The entries g encode gaps g+1. The first entry is undone last. -/

def steps : List Nat → Nat
  | [] => 0
  | g :: w => (g+1) + steps w

def offset : List Nat → Int
  | [] => 0
  | g :: w => 2^(g+1)*offset w + 3^w.length

def inverse (w : List Nat) (y : Int) : Int := 2^steps w*y - offset w

theorem inverse_nil (y : Int) : inverse [] y = y := by
  simp [inverse, steps, offset]

theorem inverse_cons (w : List Nat) (g : Nat) (y : Int) :
    inverse (g :: w) y = 2^(g+1)*inverse w y - 3^w.length := by
  unfold inverse
  rw [steps, offset, Int.pow_add, Int.mul_assoc, Int.mul_sub]
  omega

theorem inverse_odd (w : List Nat) (y : Int) (ho : y%2 = 1) :
    inverse w y % 2 = 1 := by
  cases w with
  | nil => rw [inverse_nil]; exact ho
  | cons g w =>
    rw [inverse_cons, Int.pow_succ', Int.mul_assoc]
    have := three_pow_odd w.length
    omega

theorem inverse_clear (w : List Nat) (y : Int) (ho : y%2 = 1) :
    clear w.length (inverse w y) = y := by
  induction w with
  | nil => rw [inverse_nil]; rfl
  | cons g w ih =>
    rw [List.length_cons, inverse_cons, Int.pow_succ', Int.mul_assoc,
      clear_lift, part_pow_two, part_odd _ (inverse_odd w y ho), ih]

theorem cutoff_passage (w : List Nat) (g : Nat) (y : Int) :
    (0 < -inverse (g :: w) y ∧ -inverse (g :: w) y < 3^w.length) ↔
     (offset w < 2^steps w * y ∧ 2^steps (g :: w)*y < offset (g :: w)) := by
  have hp : -inverse (g :: w) y < 3^w.length ↔ 0 < inverse w y := by
    rw [inverse_cons]
    have h := Int.pow_pos (m:=g+1) (show (0:Int) < 2 by decide)
    have hpos := Int.mul_pos h (b:=inverse w y)
    have hneg := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt h) (b:=inverse w y)
    constructor
    · intro h
      by_cases hp : 0 < inverse w y
      · exact hp
      · have := hneg (by omega)
        omega
    · intro h
      have := hpos h
      omega
  rw [hp]
  unfold inverse
  omega

theorem retained_pair (d g : Nat) (M X : Int) (hm : 0 < M)
    (hx : X ≤ 3^(d+1)) (hn : 2^(g+1)*M + 3^d ≤ X) : 3*M ≤ X := by
  have he : (1:Int) ≤ 2^g := Int.pow_pos (by decide)
  have := Int.mul_le_mul_of_nonneg_right he (Int.le_of_lt hm)
  rw [Int.pow_succ', Int.mul_assoc] at hn
  rw [Int.pow_succ'] at hx
  omega

end SignedMesh

namespace SignedMesh

/-! The exact clock and the one-sided comparison in SHORT_WORDS.md. -/

def valuation (x : Int) : Nat :=
  if x = 0 then 0 else if x % 2 = 0 then valuation (x / 2) + 1 else 0
termination_by x.natAbs
decreasing_by omega

theorem valuation_part (x : Int) : 2^valuation x * part x = x := by
  induction x using part.induct with
  | case1 => simp [part_zero]
  | case2 x hx he ih =>
    rw [valuation, ite_eq_right hx, ite_eq_left he, part.eq_def x, ite_eq_right hx,
      ite_eq_left he, Int.pow_succ', Int.mul_assoc, ih]
    omega
  | case3 x hx he =>
    rw [valuation, ite_eq_right hx, ite_eq_right he, part.eq_def x, ite_eq_right hx,
      ite_eq_right he]
    simp

def clock (x : Int) : Nat → Nat
  | 0 => 0
  | j+1 => clock x j + valuation (3*run j x+1)

theorem clock_bound (x : Int) (hp : 0 < x) (ho : x%2 = 1)
    (n : Nat) (he : ∀ i, i < n → run i x ≠ 1) :
    3^n * 2^clock x n * run n x ≤ 10^n * x := by
  induction n with
  | zero => simp [clock, run]
  | succ i ih =>
    have hv := run_pos _ hp ho i
    have hh := he i (by omega)
    have hi : 3 * (2^valuation (3*run i x+1) * S (run i x)) ≤ 10 * run i x := by
      rw [S, ite_eq_right (by omega), valuation_part]
      omega
    have nz : 0 ≤ (3:Int)^i * 2^clock x i :=
      Int.mul_nonneg (Int.pow_nonneg (by decide)) (Int.pow_nonneg (by decide))
    rw [run, clock, Int.pow_add 2, Int.pow_succ' 3, Int.pow_succ' 10]
    calc
      _ = 3^i*2^clock x i*(3*(2^valuation (3*run i x+1)*S (run i x))) := by ac_rfl
      _ ≤ 3^i*2^clock x i*(10*run i x) := Int.mul_le_mul_of_nonneg_left hi nz
      _ = 10*(3^i*2^clock x i*run i x) := by ac_rfl
      _ ≤ 10*(10^i*x) := Int.mul_le_mul_of_nonneg_left (ih (fun k hk => he k (by omega))) (by decide)
      _ = _ := by ac_rfl

theorem short_capture (x : Int) (hp : 0 < x) (ho : x%2 = 1)
    (n : Nat) (he : ∀ i, i < n → run i x ≠ 1)
    (hx : 10000^n * x^4 ≤ 10368^n) : 4*clock x n ≤ 7*n := by
  have hv := run_pos x hp ho n
  have h1 := clock_bound x hp ho n he
  have h2 : (3:Int)^n * 2^clock x n ≤ 10^n*x := by
    have hh := Int.mul_le_mul_of_nonneg_left (show (1:Int) ≤ run n x by omega)
      (Int.mul_nonneg (Int.pow_nonneg (m:=n) (show (0:Int) ≤ 3 by decide))
        (Int.pow_nonneg (m:=clock x n) (show (0:Int) ≤ 2 by decide)))
    rw [Int.mul_one] at hh
    exact Int.le_trans hh h1
  have h3 := pow_base_mono (Int.mul_nonneg (Int.pow_nonneg (by decide))
    (Int.pow_nonneg (by decide))) h2 4
  rw [Int.mul_pow, Int.mul_pow, ← Int.pow_mul, ← Int.pow_mul, ← Int.pow_mul] at h3
  apply Classical.byContradiction
  intro h
  have h4 := two_mono _ (clock x n * 4) (show 7*n+1 ≤ _ by omega)
  rw [Int.pow_succ'] at h4
  have h5 := Int.le_trans (Int.mul_le_mul_of_nonneg_left h4
      (Int.pow_nonneg (m:=n*4) (show (0:Int) ≤ 3 by decide))) h3
  rw [Nat.mul_comm n 4, Int.pow_mul, Int.pow_mul, Int.pow_mul, Int.mul_left_comm,
    ← Int.mul_pow] at h5
  change 2 * (10368:Int)^n ≤ 10000^n * x^4 at h5
  have := Int.pow_pos (m:=n) (show (0:Int) < 10368 by decide)
  omega

theorem once_one (x : Int) (i n : Nat) (hi : run i x = 1) (hin : i ≤ n) :
    run n x = 1 := by
  induction n with
  | zero => rw [show i = 0 by omega] at hi; exact hi
  | succ k ih =>
    by_cases h : i = k+1
    · rw [h] at hi; exact hi
    · rw [run, ih (by omega)]
      decide +kernel

theorem short_no_return (x : Int) (hp : 0 < x) (ho : x%2 = 1) (n : Nat)
    (hx : 10000^n * x^4 ≤ 10368^n)
    (hnext : 4*clock x (n+1) ≤ 7*(n+1)) : 4*clock x n ≤ 7*n := by
  by_cases he : ∀ i, i < n → run i x ≠ 1
  · exact short_capture x hp ho n he hx
  · have hit : run n x = 1 := by
      apply Classical.byContradiction
      intro bad
      exact he (fun i hi heq => bad (once_one x i n heq (by omega)))
    rw [clock, hit, show valuation (3*1+1) = 2 by decide +kernel] at hnext
    omega

end SignedMesh

namespace SignedMesh

/-! The second filter on the longer list from SHORT_WORDS.md §4. -/

def scaled (x : Int) (j : Nat) : Int := 2^clock x j * run j x

theorem scaled_step (x : Int) (hp : 0 < x) (ho : x%2 = 1) (j : Nat) :
    scaled x (j+1) = 3 * scaled x j + 2^clock x j := by
  have h := run_pos x hp ho j
  unfold scaled
  rw [clock, run, Int.pow_add, Int.mul_assoc, S, ite_eq_right (by omega),
    valuation_part, Int.mul_add, Int.mul_one, Int.mul_left_comm]

theorem angular_no_return (x : Int) (hp : 0 < x) (ho : x%2 = 1) (j : Nat)
    (hf : scaled x (j+1) ≤ 16 * 3^(j+1) * x) :
    scaled x j ≤ 16 * 3^j * x := by
  rw [scaled_step x hp ho, Int.pow_succ',
    show 16*(3*3^j)*x = 3*(16*3^j*x) by ac_rfl] at hf
  have := Int.pow_pos (m:=clock x j) (show (0:Int) < 2 by decide)
  omega

theorem angular_filter (x b : Int) (j : Nat)
    (hoff : scaled x j - b = 3^j * x) :
    scaled x j ≤ 16 * 3^j * x ↔ 16 * b ≤ 15 * scaled x j := by
  rw [Int.mul_assoc 16, ← hoff]
  omega

end SignedMesh
