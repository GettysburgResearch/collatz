import Std

/-!
Rational pseudo-trajectories with **prescribed** bits.  A bit is allowed
to disagree with the parity of the current state. The odd part D of the
denominator stays fixed in this representation. Only factors of two
are cancelled.
-/

namespace Corrected

structure Register where
  num : Int
  exponent : Nat

/-- The value is num / (D * 2^exponent), for fixed positive odd D. -/
def Reduced (z : Register) : Prop := 0 < z.exponent → z.num % 2 = 1

private theorem register_eq {x y : Register} (a : x.num = y.num)
    (b : x.exponent = y.exponent) : x = y := by
  cases x; cases y; simp_all

def Same (x y : Register) : Prop :=
  x.num * 2^y.exponent = y.num * 2^x.exponent

def force (D : Int) (v : Bool) (z : Register) : Int :=
  if v then 3*z.num + D * 2^z.exponent else z.num

def step (D : Int) (v : Bool) (z : Register) : Register :=
  let n := force D v z
  if n % 2 = 0 then ⟨n/2,z.exponent⟩ else ⟨n,z.exponent+1⟩

theorem step_eq (D : Int) (v : Bool) (z : Register) :
    (step D v z).num * 2^(z.exponent+1) =
      force D v z * 2^(step D v z).exponent := by
  unfold step
  dsimp
  split <;> simp only
  · rename_i he
    rw [Int.pow_succ, ← Int.mul_assoc, Int.mul_right_comm,
        Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero he)]

private theorem even_power {i : Nat} (hi : 0 < i) (D : Int) : (D*2^i)%2 = 0 := by
  cases i with
  | zero => omega
  | succ i =>
    rw [Int.pow_succ, ← Int.mul_assoc]
    omega

private theorem positive_step {z : Register} (r : Reduced z) (hz : 0 < z.exponent)
    (D : Int) (v : Bool) : (force D v z)%2 = 1 := by
  have := r hz
  have := even_power hz D
  cases v <;> simp only [force, Bool.false_eq_true, ↓reduceIte] <;> omega

theorem reduced_step {z : Register} (r : Reduced z) (D : Int) (v : Bool) :
    Reduced (step D v z) := by
  unfold step Reduced
  dsimp
  split
  · rename_i h
    intro hp
    have := positive_step r hp D v
    omega
  · rename_i h
    have := Int.emod_two_eq (force D v z)
    intro _
    change force D v z % 2 = 1
    omega

theorem growth {z : Register} (r : Reduced z) (hz : 0 < z.exponent)
    (D : Int) (v : Bool) : (step D v z).exponent = z.exponent+1 := by
  simp [step,positive_step r hz D v]

private theorem apart {x y : Register} (ry : Reduced y) (h : x.exponent < y.exponent) :
    ¬ Same x y := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (Nat.le_of_lt h)
  intro e
  unfold Same at e
  rw [hk, Nat.add_comm x.exponent, Int.pow_add, ← Int.mul_assoc] at e
  have he := Int.eq_of_mul_eq_mul_right (Int.pow_ne_zero (by decide : (2:Int) ≠ 0)) e
  have ho := ry (by omega)
  have hz := even_power (show 0 < k by omega) x.num
  omega

private theorem bit_of_zero {D : Int} (hd : D%2 = 1) {z : Register} (hz : z.exponent = 0)
    {v : Bool} (hv : (step D v z).exponent = 0) :
    v = decide (z.num%2 = 1) := by
  have he : force D v z % 2 = 0 := by
    apply Classical.byContradiction
    intro h
    simp [step,h] at hv
  cases v <;> simp [force,hz] at he ⊢ <;> omega

def EventuallyPeriodic (v : Nat → Bool) : Prop :=
  ∃ i p : Nat, 0 < p ∧ ∀ k, v (i+k) = v (i+k+p)

variable {D : Int} {v : Nat → Bool} {z : Nat → Register}

private theorem all_reduced (initial : Reduced (z 0))
    (orbit : ∀ i, z (i+1) = step D (v i) (z i)) (n : Nat) : Reduced (z n) := by
  induction n with
  | zero => exact initial
  | succ n ih => rw [orbit]; exact reduced_step ih _ _

theorem after_exit (initial : Reduced (z 0)) (orbit : ∀ i, z (i+1) = step D (v i) (z i))
    {n : Nat} (exit : 0 < (z n).exponent) (k : Nat) :
    (z (n+k)).exponent = (z n).exponent+k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [← Nat.add_assoc, orbit, growth (all_reduced initial orbit (n+k)) (by omega), ih, Nat.add_assoc]

/-- A prescribed aperiodic word can have an initial repetition.
Every rational pseudo-trajectory is nevertheless eventually injective. -/
theorem eventual_injection (hd : D%2=1) (initial : Reduced (z 0))
    (orbit : ∀ i, z (i+1) = step D (v i) (z i))
    (aperiodic : ¬ EventuallyPeriodic v) :
    ∃ N, ∀ i j, N ≤ i → i < j → ¬ Same (z i) (z j) := by
  by_cases h : ∃ n, 0 < (z n).exponent
  · obtain ⟨n,hn⟩ := h
    refine ⟨n,?_⟩
    intro i j hi hij
    apply apart (all_reduced initial orbit j)
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hi
    obtain ⟨l,hl⟩ := Nat.exists_eq_add_of_le (show n ≤ j by omega)
    rw [hl,after_exit initial orbit hn,after_exit initial orbit hn]
    omega
  · have allZero (n : Nat) : (z n).exponent = 0 := by
      have : ¬ 0 < (z n).exponent := fun f => h ⟨n,f⟩
      omega
    have parity (n : Nat) : v n = decide ((z n).num%2 = 1) :=
      bit_of_zero hd (allZero n) (by rw [← orbit]; exact allZero _)
    refine ⟨0,?_⟩
    intro i j _ hij eq
    obtain ⟨p,rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_lt hij)
    have start : z i = z (i+p) := by
      simp [Same,allZero] at eq
      have he : (z i).exponent = (z (i+p)).exponent := by rw [allZero,allZero]
      exact register_eq eq he
    have together (k : Nat) : z (i+k) = z (i+k+p) := by
      induction k with
      | zero => exact start
      | succ k ih =>
        have bits : v (i+k) = v (i+k+p) := by rw [parity,parity (i+k+p),ih]
        rw [← Nat.add_assoc, Nat.add_right_comm (i+k) 1 p,orbit,orbit (i+k+p),bits,ih]
    apply aperiodic
    refine ⟨i,p,by omega,?_⟩
    intro k
    rw [parity,parity (i+k+p),together k]

/-- Before division by 2^n, the coefficient of the initial value. -/
def slope (w : Nat → Bool) : Nat → Int
  | 0 => 1
  | n+1 => if w n then 3*slope w n else slope w n

private theorem odd_slope (w : Nat → Bool) (n) : slope w n % 2 = 1 := by
  induction n with
  | zero => simp [slope]
  | succ n ih => rw [slope]; split <;> omega

/-- A collision gives a nontrivial integer linear equation in the
starting value. An irrational starting value cannot satisfy one. -/
theorem slope_separation (w : Nat → Bool) {i j : Nat} (h : i < j) :
    slope w i * 2^j ≠ slope w j * 2^i :=
  apart (x := ⟨slope w i,i⟩) (y := ⟨slope w j,j⟩) (fun _ => odd_slope w j) h

end Corrected

#print axioms Corrected.step_eq
#print axioms Corrected.after_exit
#print axioms Corrected.eventual_injection
#print axioms Corrected.slope_separation
