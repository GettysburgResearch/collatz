import Std

/- Finite raw-step identities for the signed-pattern transfer.
   The analytic sampling theorem and directed color separation are written inputs. -/
namespace SignedPatternKernel

def step (x : Int) : Int := if x % 2 = 0 then x / 2 else (3*x+1)/2

def oddBit (x : Int) : Nat := if x % 2 = 0 then 0 else 1

def run : Nat → Int → Int
  | 0, x => x
  | k+1, x => run k (step x)

def grade : Nat → Int → Nat
  | 0, _ => 0
  | k+1, x => oddBit x + grade k (step x)

theorem step_lift (x z : Int) :
    step (x + 2*z) = step x + (3:Int)^(oddBit x)*z := by
  have h : (x + 2*z) % 2 = x%2 := by omega
  unfold step oddBit
  rw [h]
  split <;> simp_all <;> omega

theorem grade_le (k : Nat) (x : Int) : grade k x ≤ k := by
  induction k generalizing x with
  | zero => simp [grade]
  | succ k ih =>
    have h := ih (step x)
    simp only [grade]
    unfold oddBit
    split <;> omega

theorem grade_gap (a b s : Nat) (x y : Int) (h : a+s < b) :
    a + grade s x < b + grade s y := by
  have := grade_le s x
  omega

theorem run_lift (k : Nat) (x z : Int) :
    run k (x + (2:Int)^k*z) = run k x + (3:Int)^(grade k x)*z := by
  induction k generalizing x z with
  | zero => simp [run, grade]
  | succ k ih =>
    simp only [run, grade, Int.pow_succ (2:Int)]
    rw [show (2:Int)^k * 2 * z = 2 * ((2:Int)^k * z) by grind]
    rw [step_lift]
    rw [show (3:Int)^(oddBit x) * (2^k*z) = 2^k*((3:Int)^(oddBit x)*z) by grind]
    rw [ih, Int.pow_add]
    grind

theorem grade_lift (k : Nat) (x z : Int) : grade k (x + (2:Int)^k*z) = grade k x := by
  induction k generalizing x z with
  | zero => simp [grade]
  | succ k ih =>
    simp only [grade, Int.pow_succ (2:Int)]
    rw [show (2:Int)^k * 2 * z = 2 * ((2:Int)^k * z) by grind]
    have hb : oddBit (x+2*(2^k*z)) = oddBit x := by
      unfold oddBit
      rw [show (x+2*(2^k*z))%2=x%2 by omega]
    rw [hb, step_lift]
    rw [show (3:Int)^(oddBit x) * (2^k*z) = 2^k*((3:Int)^(oddBit x)*z) by grind]
    rw [ih]

-- The five ordinary affine laws are certified at their common low representative.
-- run_lift supplies every high-part substitution from these exact calculations.
def root : Int := 162677237892493944739201712068587980615797702656
def a : Int := 51661781218776211394220947393986836901629822487427809496774920855
def b : Int := 38243857962271367148710265755756774520143654693

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem example_five :
    ([-1,-4,-16,-5,-20] : List Int).map (fun d => (run 159 (root+d), grade 159 (root+d))) =
      [(a,137),(a,137),(a,137),(b,99),(b,99)] := by decide

#print axioms step_lift
#print axioms grade_gap
#print axioms grade_lift
#print axioms run_lift
#print axioms example_five
end SignedPatternKernel
