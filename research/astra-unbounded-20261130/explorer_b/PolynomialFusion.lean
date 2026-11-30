import Std

namespace Collatz.Unbounded.PolynomialFusion

/-- Integer Horner coefficients in ascending order. -/
def eval : List Int → Int → Int
  | [], _ => 0
  | a :: cs, x => a + x * eval cs x

/-- The integer first divided difference, also defined on the diagonal. -/
def secant : List Int → Int → Int → Int
  | [], _, _ => 0
  | _ :: cs, x, y => eval cs x + y * secant cs x y

theorem polynomialSecant (cs : List Int) (x y : Int) :
    eval cs x - eval cs y = (x-y) * secant cs x y := by
  induction cs with
  | nil => simp [eval, secant]
  | cons a cs ih =>
    simp only [eval, secant]
    have h := congrArg (fun t : Int => y*t) ih
    grind

/-- The high-digit map on each derivative stratum has odd secant slope. -/
theorem oddSecant (cs : List Int) (k x y : Int) :
    (2*k+1)*x+2*eval cs x-((2*k+1)*y+2*eval cs y) =
      (x-y)*(2*(k+secant cs x y)+1) := by
  have h := polynomialSecant cs x y
  grind

def deriv : List Int → Int → Int
  | [], _ => 0
  | _ :: cs, x => eval cs x + x * deriv cs x

def remainder : List Int → Int → Int → Int
  | [], _, _ => 0
  | _ :: cs, r, h => deriv cs r + (r+h)*remainder cs r h

theorem taylor (cs : List Int) (r h : Int) :
    eval cs (r+h) = eval cs r + h*deriv cs r + h^2*remainder cs r h := by
  induction cs with
  | nil => simp [eval, deriv, remainder]
  | cons a cs ih =>
    simp only [eval, deriv, remainder]
    rw [ih]
    grind

/-- If s is 2^v and s*c is the derivative at r, varying r by 2*s*u
    exposes the odd linear coefficient of the high-digit polynomial. -/
theorem criticalExpansion (cs : List Int) (r s c u : Int)
    (derivative : deriv cs r = s*c) :
    eval cs (r+2*s*u) = eval cs r +
      2*s^2*(c*u+2*u^2*remainder cs r (2*s*u)) := by
  rw [taylor, derivative]
  grind

/-- Exact comparison of a product with its midpoint square for even offsets. -/
theorem midpointSquare (p a b : Int) :
    (p+a+b)^2 = (p+2*a)*(p+2*b)+(a-b)^2 := by
  grind

/-- Exactly equal offset sums leave a constant polynomial difference. -/
theorem equalSum (p a b c d : Int) (heq : a+b=c+d) :
    (p+a)*(p+b)-(p+c)*(p+d) = a*b-c*d := by
  have h := congrArg (fun x : Int => p*x) heq
  grind

#print axioms polynomialSecant
#print axioms oddSecant
#print axioms taylor
#print axioms criticalExpansion
#print axioms midpointSquare
#print axioms equalSum

end Collatz.Unbounded.PolynomialFusion
