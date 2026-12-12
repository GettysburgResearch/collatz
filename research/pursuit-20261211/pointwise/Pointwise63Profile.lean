import Std

/-!
Finite shift calculus for the simultaneous clock profile.
All arrays are integer-valued after clearing denominators.
-/

namespace Pointwise63.Profile

abbrev Grid := Int → Int → Int

def shift (r j : Int) (f : Grid) : Grid := fun t q => f (t-r) (q-j)

def walk : Nat → Grid → Grid
  | 0, f => f
  | k+1, f => fun t q => walk k f (t-1) q + walk k f (t-1) (q-1)

theorem walk_shift (r j : Int) (k : Nat) (f : Grid) :
    walk k (shift r j f) = shift r j (walk k f) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    funext t q
    rw [walk,ih]
    simp only [shift,walk]
    rw [show t-1-r=t-r-1 by omega,show q-1-j=q-j-1 by omega]

theorem walk_add (k : Nat) (f g : Grid) (t q : Int) :
    walk k (fun u v => f u v + g u v) t q = walk k f t q + walk k g t q := by
  induction k generalizing t q with
  | zero => rfl
  | succ k ih =>
    simp only [walk]
    rw [ih,ih]
    omega

theorem walk_mul (k : Nat) (a : Int) (f : Grid) (t q : Int) :
    walk k (fun u v => a*f u v) t q = a * walk k f t q := by
  induction k generalizing t q with
  | zero => rfl
  | succ k ih =>
    simp only [walk]
    rw [ih,ih,Int.mul_add]

/-- Twice the signed error at depth j+1. -/
def err (M : Nat → Grid) (j : Nat) : Grid :=
  fun t q => 2*M (j+1) t q - (M j (t-1) q + M j (t-1) (q-1))

theorem walk_err (M : Nat → Grid) (n k : Nat) (t q : Int) :
    2 * walk k (M (n+1)) t q =
      walk (k+1) (M n) t q + walk k (err M n) t q := by
  induction k generalizing t q with
  | zero =>
    simp [walk,err]
    omega
  | succ k ih =>
    have a := ih (t-1) q
    have b := ih (t-1) (q-1)
    simp only [walk] at a b ⊢
    omega

/-- The j-th source term has multiplier 2^j and walk length n-1-j. -/
def source (M : Nat → Grid) : Nat → Nat → Grid
  | 0, _ => fun _ _ => 0
  | n+1, k => fun t q =>
      (2:Int)^n * walk k (err M n) t q + source M n (k+1) t q

theorem expand (M : Nat → Grid) (n k : Nat) (t q : Int) :
    (2:Int)^n * walk k (M n) t q =
        walk (k+n) (M 0) t q + source M n k t q := by
  induction n generalizing k with
  | zero => simp [source]
  | succ n ih =>
    rw [Int.pow_succ,Int.mul_assoc,walk_err,Int.mul_add,ih (k+1),source,
        show k+1+n=k+(n+1) by omega]
    dsimp
    omega

def weight : Nat → Int → Int
  | 0, q => if q=0 then 1 else 0
  | n+1, q => weight n q + weight n (q-1)

def point (r j : Int) : Grid :=
  fun t q => if t=r ∧ q=j then 1 else 0

theorem kernel (k : Nat) (r j t q : Int) :
    walk k (point r j) t q =
      if t=r+(k:Int) then weight k (q-j) else 0 := by
  induction k generalizing t q with
  | zero =>
    simp only [walk,point,weight,Int.natCast_zero,Int.add_zero]
    split <;> split <;> (try split) <;> omega
  | succ k ih =>
    simp only [walk,ih,weight,show q-1-j=q-j-1 by omega]
    split <;> split <;> omega

/-- The signed excess against the endpoint weight equals a nonnegative
    mismatch cost. Here g is a conditional sign with denominator a. -/
theorem mismatch {a g w : Int} (lower : -a ≤ g) (upper : g ≤ a) :
    w*g - w*(if w < 0 then a else -a) =
      (w.natAbs : Int) * (g - (if w < 0 then a else -a)).natAbs := by
  split
  next h =>
    rw [show (w.natAbs : Int) = -w by omega,
      show ((g-a).natAbs : Int) = a-g by omega]
    grind
  next h =>
    rw [show (w.natAbs : Int) = w by omega,
      show ((g - -a).natAbs : Int) = g+a by omega]
    grind

end Pointwise63.Profile

#print axioms Pointwise63.Profile.walk_shift
#print axioms Pointwise63.Profile.expand
#print axioms Pointwise63.Profile.kernel
#print axioms Pointwise63.Profile.mismatch
