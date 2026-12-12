import Std

/-! Exact finite calculus for harmonic intervals of ratio three.
An average of adjacent differences at k tosses becomes an
average against the signed displacement at k+1 tosses. -/
namespace Critical

def total : Nat → (Int → Int) → Int
 | 0, f => f 0
 | k+1, f => total k (fun z => f (z+1)) + total k (fun z => f (z-1))

theorem add (k : Nat) (f g : Int → Int) :
    total k (fun z => f z + g z) = total k f + total k g := by
  induction k generalizing f g with
  | zero => rfl
  | succ k ih =>
    simp only [total.eq_2]
    rw [ih (fun z => f (z+1)) (fun z => g (z+1)),
        ih (fun z => f (z-1)) (fun z => g (z-1))]
    omega

theorem sub (k : Nat) (f g : Int → Int) :
    total k (fun z => f z - g z) = total k f - total k g := by
  induction k generalizing f g with
  | zero => rfl
  | succ k ih =>
    simp only [total.eq_2]
    rw [ih (fun z => f (z+1)) (fun z => g (z+1)),
        ih (fun z => f (z-1)) (fun z => g (z-1))]
    omega

theorem mul (k : Nat) (c : Int) (f : Int → Int) :
    total k (fun z => c*f z) = c * total k f := by
  induction k generalizing f with
  | zero => rfl
  | succ k ih =>
    simp only [total.eq_2]
    rw [ih (fun z => f (z+1)),
         ih (fun z => f (z-1)),Int.mul_add]

theorem flip (k : Nat) (f : Int → Int) :
    total k (fun z => f (-z)) = total k f := by
  induction k generalizing f with
  | zero => simp [total]
  | succ k ih =>
    simp only [total.eq_2]
    rw [Int.add_comm]
    congr 1
    · rw [← ih (fun z => f (z+1))]
      exact congrArg _ (funext (fun z => congrArg f (by omega)))
    · rw [← ih (fun z => f (z-1))]
      exact congrArg _ (funext (fun z => congrArg f (by omega)))

theorem exchange (k : Nat) (f : Int → Int) :
    total (k+1) (fun z => z*f z) =
      ((k:Int)+1)*total k (fun z => f (z+1) - f (z-1)) := by
  induction k generalizing f with
  | zero => simp [total]; omega
  | succ k ih =>
    rw [total, show (fun z => (z+1)*f (z+1)) =
        (fun z => z*f (z+1) + f (z+1)) by funext; grind,
        show (fun z => (z-1)*f (z-1)) =
        (fun z => z*f (z-1) - f (z-1)) by funext; grind]
    rw [add _ (fun z => z*f (z+1)) (fun z => f (z+1)),
        sub _ (fun z => z*f (z-1)) (fun z => f (z-1))]
    rw [ih (fun z => f (z+1)),ih (fun z => f (z-1))]
    have t : total k (fun z => f (z+1+1) - f (z-1+1)) +
        total k (fun z => f (z+1-1) - f (z-1-1)) =
        total (k+1) (fun z => f (z+1) - f (z-1)) := by
      rw [total]
      simp
    have w := sub (k+1) (fun z => f (z+1)) (fun z => f (z-1))
    simp only [Int.natCast_add,Int.natCast_one]
    grind

theorem constant (n : Nat) (c : Int) : total n (fun _ => c) = c*2^n := by
  induction n with
  | zero => simp [total]
  | succ n ih => rw [total,ih,Int.pow_succ]; grind

theorem variance (k : Nat) :
    total (k+1) (fun z => z*z) = ((k:Int)+1)*2^(k+1) := by
  rw [exchange k (fun z => z),show (fun z : Int => z+1-(z-1)) =
      (fun _ => (2:Int)) by funext; omega,constant,Int.pow_succ]
  grind

theorem positive_half (k : Nat) :
    total (k+1) (fun z => z * max z 0) = ((k:Int)+1)*2^k := by
  let f : Int → Int := fun z => z*max z 0
  have h : (fun z => f z + f (-z)) = (fun z => z*z) := by
    funext z
    unfold f
    grind
  have p := congrArg (total (k+1)) h
  rw [add _ f (fun z => f (-z)),flip,variance,Int.pow_succ] at p
  change total (k+1) f = _
  rw [← Int.mul_assoc] at p
  omega

theorem compare (k : Nat) (f g : Int → Int) (h : ∀ z, f z ≤ g z) :
    total k f ≤ total k g := by
  induction k generalizing f g with
  | zero => exact h 0
  | succ k ih =>
    rw [total,total]
    exact Int.add_le_add (ih _ _ (fun z => h (z+1))) (ih _ _ (fun z => h (z-1)))

theorem lower (k : Nat) (f : Int → Int) (c : Int)
    (base : ∀ z, z ≤ 0 → f z = 0) (slope : ∀ z, 0 < z → c*z ≤ f z) :
    c * (2:Int)^k ≤ total k (fun z => f (z+1)-f (z-1)) := by
  have h : ∀ z, c*(z*max z 0) ≤ z*f z := by
    intro z
    by_cases p : 0 < z
    · have := Int.mul_le_mul_of_nonneg_left (slope z p) (Int.le_of_lt p)
      grind
    · have := base z (by omega)
      grind
  have b := compare (k+1) _ _ h
  rw [mul _ c (fun z => z * max z 0),positive_half,exchange] at b
  apply Int.le_of_mul_le_mul_left _ (show 0 < (k:Int)+1 by omega)
  grind

end Critical
#print axioms Critical.exchange
#print axioms Critical.variance
#print axioms Critical.positive_half
#print axioms Critical.lower
