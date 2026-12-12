import OneBit

/-! At any horizon the actual time spent before the first hit of 1
is bounded on both sides by the parity excess, up to a height term. -/
namespace Delay
open Pointwise63.Atoms

def excess (x n : Nat) : Int := 2 * (odds x n : Int) - n
def sign (x n : Nat) : Int := 2 * (run x n % 2 : Int) - 1

theorem step (x n : Nat) : excess x (n+1) = excess x n + sign x n := by
  unfold excess sign
  rw [odds]
  omega

theorem positive (x i : Nat) (hx : 0 < x) : 0 < run x i := by
  induction i with
  | zero => exact hx
  | succ n ih =>
    rw [run]
    unfold T
    split <;> omega

/-- Exactly the number of departures strictly before first hitting 1,
truncated to the first n departures. -/
def spent (x : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => if spent x n = n ∧ run x n ≠ 1 then n+1 else spent x n

theorem first (x n : Nat) (hx : 0 < x) :
    spent x n ≤ n ∧ (∀ i, i < spent x n → 1 < run x i) ∧
    (spent x n < n → run x (spent x n) = 1) := by
  induction n with
  | zero => simp [spent]
  | succ n ih =>
    obtain ⟨h,hpre,hend⟩ := ih
    rw [spent]
    split
    next e =>
      refine ⟨by omega, ?_, by omega⟩
      intro i hi
      by_cases q : i=n
      · rw [q]
        have := positive x n hx
        omega
      · exact hpre i (by omega)
    next e =>
      refine ⟨by omega, hpre, fun _ => ?_⟩
      by_cases q : spent x n = n
      · rw [q]; omega
      · exact hend (by omega)

theorem tail (x k n : Nat) (h : k ≤ n) (hit : run x k = 1) :
    (run x n = 1 ∧ excess x n = excess x k) ∨
    (run x n = 2 ∧ excess x n = excess x k + 1) := by
  induction n with
  | zero =>
    have : k=0 := by omega
    subst k; exact Or.inl ⟨hit,rfl⟩
  | succ n ih =>
    by_cases q : k=n+1
    · subst k; exact Or.inl ⟨hit,rfl⟩
    rw [step,run]
    rcases ih (by omega) with ⟨e,d⟩|⟨e,d⟩
    · right
      rw [d,sign,e]
      exact ⟨rfl,rfl⟩
    · left
      rw [d,sign,e]
      exact ⟨rfl,by omega⟩

theorem bounds {x n h : Nat} (pos : 0 < x) (small : x^4 ≤ 2^h) :
    (spent x n : Int) ≤ 7 * excess x n + 2*h ∧
    excess x n ≤ (spent x n : Int) + 1 := by
  obtain ⟨le,pre,stop⟩ := first x n pos
  let k := spent x n
  have growth : 4*k ≤ 7*odds x k+h := by
    have e := OneBit.expansion x k pre
    have p := Nat.pow_pos (positive x k pos) (n:=4)
    have l := Nat.le_trans (Nat.le_mul_of_pos_right _ p) e
    have r := Nat.le_trans l (Nat.mul_le_mul_left _ small)
    rw [← Nat.pow_add] at r
    apply Nat.le_of_not_gt
    intro f
    exact Nat.not_le_of_gt (Nat.pow_lt_pow_right (by decide : 1 < 2) f) r
  have top (i : Nat) : odds x i ≤ i := by
    induction i with
    | zero => simp [odds]
    | succ j ih => rw [odds]; omega
  have u := top k
  have c : excess x k ≤ excess x n ∧ excess x n ≤ excess x k + 1 := by
    by_cases eq : k=n
    · rw [eq]; omega
    · have := tail x k n le (stop (by omega))
      omega
  have d : excess x k = 2*(odds x k : Int) - k := rfl
  omega

theorem shift (x n : Nat) :
    run x (n+1) = run (T x) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [run,ih]; rfl

theorem source (x n : Nat) :
    excess (T x) n = excess x (n+1) - sign x 0 := by
  induction n with
  | zero =>
    rw [step]
    simp [excess,odds]
  | succ n ih =>
    rw [step,ih,step x (n+1)]
    unfold sign
    rw [shift]
    omega

theorem doubled (x n : Nat) : excess (2*x) (n+1) = excess x n - 1 := by
  have a := source (2*x) n
  rw [show T (2*x) = x by simp [T],sign,run] at a
  omega

/-- The cleared coefficient from the three weights at x, (3x+1)/2
and (6x+1)/2. The common denominator includes 2x. -/
def num (H x : Int) := H*(4*H*x - 2*H - 7*x - 1)
def den (H x : Int) := 2*x*(H+x)*(2*H+3*x+1)*(2*H+6*x+1)

theorem kernel (H x : Int) :
    -(H*(2*H+3*x+1)*(2*H+6*x+1)) +
      4*H*(H+x)*(2*H+6*x+1) - 2*H*(H+x)*(2*H+3*x+1) =
        num H x := by
  unfold num
  grind

theorem lower (H x : Int) (large : 8 ≤ H) (pos : 1 ≤ x) :
    H*H*x ≤ num H x := by
  have h : 8*x ≤ H*x := Int.mul_le_mul_of_nonneg_right large (by omega)
  have q : H ≤ H*x := by
    simpa using Int.mul_le_mul_of_nonneg_left pos (show 0 ≤ H by omega)
  unfold num
  rw [Int.mul_assoc,Int.mul_assoc 4]
  apply Int.mul_le_mul_of_nonneg_left <;> omega

/-- Before entry, the survival indicator is read one step earlier
in the inverse tree. m ≥ 1 absorbs the exceptional step out of 1. -/
def alive (x m : Nat) := ∀ i, i ≤ m → run x i ≠ 1

theorem later (x m : Nat) (hm : 1 ≤ m) :
    alive (T x) m ↔ alive x (m+1) := by
  constructor
  · intro p i h
    cases i with
    | zero =>
      rw [run]
      intro f
      subst x
      exact p 1 hm rfl
    | succ i => rw [shift]; exact p i (by omega)
  · intro p i hi
    rw [← shift]
    exact p (i+1) (by omega)

theorem twice (x m : Nat) : alive (2*x) (m+1) ↔ alive x m := by
  constructor
  · intro p i hi
    have a := p (i+1) (by omega)
    rwa [shift, show T (2*x) = x by simp [T]] at a
  · intro p i hi
    cases i with
    | zero => rw [run]; omega
    | succ i =>
      rw [shift, show T (2*x) = x by simp [T]]
      exact p i (by omega)

/-- Normalization at one x with common denominator den H x.
The multiplier B is the value at horizon m. The new value at
horizon m+1 is B minus the indicator h of first entry then. -/
theorem split_weight (H x B h : Int) :
    -(H*(2*H+3*x+1)*(2*H+6*x+1)) * B +
      4*H*(H+x)*(2*H+6*x+1) * (B-h) -
      2*H*(H+x)*(2*H+3*x+1) * B =
        num H x * B - 4*H*(H+x)*(2*H+6*x+1) * h := by
  rw [← kernel]
  grind

theorem survives_to_bound (x m : Nat) (hx : 0 < x) :
    alive x m ↔ spent x (m+1) = m+1 := by
  obtain ⟨le,pre,last⟩ := first x (m+1) hx
  constructor
  · intro ha
    apply Classical.byContradiction
    intro hn
    exact ha _ (by omega) (last (by omega))
  · intro h i hi
    have := pre i (by omega)
    omega
end Delay
#print axioms Delay.first
#print axioms Delay.bounds
#print axioms Delay.source
#print axioms Delay.doubled
#print axioms Delay.kernel
#print axioms Delay.lower
#print axioms Delay.later
#print axioms Delay.twice
#print axioms Delay.split_weight
#print axioms Delay.survives_to_bound
