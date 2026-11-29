import Std

namespace CollatzHorizon.PrimeParitySplit

def step (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3*n+1)/2

def endpoint : Nat → Nat → Nat
  | 0, n => n
  | s+1, n => endpoint s (step n)

def grade : Nat → Nat → Nat
  | 0, _ => 0
  | s+1, n => n%2 + grade s (step n)

theorem oneLift (c h : Nat) : step (c+2*h) = step c + 3^(c%2)*h := by
  have hm : (c+2*h)%2 = c%2 := by omega
  by_cases hc : c%2=0
  · simp [step, hm, hc]
    omega
  · have ho : c%2=1 := by omega
    simp [step, hm, ho]
    omega

/-- The odd grade is constant on each binary cylinder. Its endpoint
difference on a lift is the grade-dependent power of three. -/
theorem affineLift (s c j : Nat) :
    endpoint s (c+2^s*j) = endpoint s c + 3^(grade s c)*j ∧
    grade s (c+2^s*j) = grade s c := by
  induction s generalizing c j with
  | zero => simp [endpoint, grade]
  | succ s ih =>
    have hp : 2^(s+1)*j = 2*(2^s*j) := by rw [Nat.pow_succ]; ac_rfl
    have hm : (c+2^(s+1)*j)%2 = c%2 := by rw [hp]; omega
    have hs : step (c+2^(s+1)*j) = step c + 2^s*(3^(c%2)*j) := by
      rw [hp, oneLift]
      congr 1
      ac_rfl
    obtain ⟨he, hg⟩ := ih (step c) (3^(c%2)*j)
    constructor
    · rw [endpoint, endpoint, hs, he, grade, Nat.pow_add]
      congr 1
      ac_rfl
    · simp only [grade, hm, hs, hg]

/-- The un-reduced cross term for two high dyadic units is an integral
multiple of the ambient modulus whenever r ≤ s. -/
theorem unitLinearization (r s a b : Nat) (hrs : r ≤ s) :
    (1+2^s*a)*(1+2^s*b) =
    1+2^s*(a+b)+2^(s+r)*(2^(s-r)*a*b) := by
  have hp : 2^s*2^s = 2^(s+r)*2^(s-r) := by
    rw [← Nat.pow_add, ← Nat.pow_add]
    congr 1
    omega
  rw [Nat.add_mul, Nat.one_mul, Nat.mul_add, Nat.mul_one, Nat.mul_add]
  have he : 2^s*a*(2^s*b) = 2^(s+r)*(2^(s-r)*a*b) := by
    calc
      _ = (2^s*2^s)*(a*b) := by ac_rfl
      _ = _ := by rw [hp]; ac_rfl
  rw [he]
  omega

/-- An integral affine correction smaller than the input cannot reverse
strict coefficient descent. -/
theorem integerDescent (n q d A y : Nat) (h : d*y=q*n+A)
    (hA : A<n) (hq : q<d) : y<n := by
  apply Nat.lt_of_not_ge
  intro hy
  have h1 : (q+1)*n ≤ d*n := Nat.mul_le_mul_right n hq
  have h2 : d*n ≤ d*y := Nat.mul_le_mul_left d hy
  rw [Nat.add_mul, Nat.one_mul] at h1
  omega

#print axioms affineLift
#print axioms unitLinearization
#print axioms integerDescent

end CollatzHorizon.PrimeParitySplit
