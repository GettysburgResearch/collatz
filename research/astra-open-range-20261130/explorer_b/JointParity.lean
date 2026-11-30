import Std

namespace JointParity

def multiplier (x : Int) : Int := if x % 2 = 0 then 1 else 3

def step (x : Int) : Int :=
  if x % 2 = 0 then x / 2 else (3 * x + 1) / 2

def walk : Nat → Int → Int
  | 0, x => x
  | t + 1, x => walk t (step x)

def slope : Nat → Int → Int
  | 0, _ => 1
  | t + 1, x => slope t (step x) * multiplier x

theorem step_lift (x u : Int) :
    step (x + 2 * u) = step x + multiplier x * u := by
  have h : (x + 2 * u) % 2 = x % 2 := by omega
  unfold step multiplier
  rw [h]
  split <;> omega

theorem prefix_lift (t : Nat) (x u : Int) :
    walk t (x + (2 : Int)^t * u) = walk t x + slope t x * u := by
  induction t generalizing x u with
  | zero => simp [walk, slope]
  | succ t ih =>
    change walk t (step (x + (2 : Int)^(t+1) * u))
      = walk t (step x) + slope t (step x) * multiplier x * u
    have d : (2 : Int)^(t+1)*u = 2*(2^t*u) := by
      rw [Int.pow_succ]
      grind
    rw [d, step_lift]
    have d' : multiplier x * ((2 : Int)^t*u) = 2^t*(multiplier x*u) := by grind
    rw [d', ih]
    grind

theorem affine_pair_lifts (t : Nat) (x p d u : Int) :
    walk t (p*(x + (2 : Int)^t*u)+d)
      = walk t (p*x+d) + slope t (p*x+d) * (p*u) := by
  have h : p*(x + (2 : Int)^t*u)+d = (p*x+d)+2^t*(p*u) := by grind
  rw [h, prefix_lift]

/-- Odd base cells a = 1 or 3 mod 4 have relative raw clocks 2 and 3. -/
theorem square_clock_lifts (a u : Int) :
    walk 2 (a+4*u) = walk 2 a + slope 2 a * u ∧
    walk 3 ((a+4*u)^2) = walk 3 (a^2) + slope 3 (a^2)*(a*u+2*u^2) := by
  constructor
  · exact prefix_lift 2 a u
  · have h : (a+4*u)^2 = a^2 + (2 : Int)^3 * (a*u+2*u^2) := by grind
    rw [h, prefix_lift]

theorem quadratic_difference (a u v : Int) :
    (a*u+2*u^2) - (a*v+2*v^2) = (u-v)*(a+2*(u+v)) := by grind

theorem odd_quadratic_difference (b u v : Int) :
    ∃ k : Int,
      ((2*b+1)*u+2*u^2) - ((2*b+1)*v+2*v^2) = (u-v)*(2*k+1) := by
  refine ⟨b+u+v, ?_⟩
  rw [quadratic_difference]
  grind

end JointParity

#print axioms JointParity.step_lift
#print axioms JointParity.prefix_lift
#print axioms JointParity.affine_pair_lifts
#print axioms JointParity.square_clock_lifts
#print axioms JointParity.quadratic_difference
#print axioms JointParity.odd_quadratic_difference
