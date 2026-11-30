import Std

namespace ConsecutiveProduct

/-- Physical shortcut endpoint and the number of odd departures. -/
def run : Nat → Nat → Nat × Nat
  | 0, x => (x, 0)
  | t + 1, x =>
    let bit := x % 2
    let next := if bit = 0 then x / 2 else (3*x + 1) / 2
    let tail := run t next
    (tail.1, tail.2 + bit)

theorem appendRun (t h x : Nat) :
    run (t+h) x = ((run h (run t x).1).1, (run t x).2 + (run h (run t x).1).2) := by
  induction t generalizing x with
  | zero => simp [run]
  | succ t ih =>
    rw [Nat.succ_add]
    simp only [run, ih]
    congr 1
    omega

/-- Prefix numerators retain the physical coefficient after multiplying two factor states. -/
theorem productNumerator (i j g h p q u v c d : Nat)
    (hp : 2^i*u = 3^g*p+c) (hq : 2^j*v = 3^h*q+d) :
    2^(i+j)*(u*v) = 3^(g+h)*(p*q) + (3^g*p*d + c*(3^h*q) + c*d) := by
  calc
    2^(i+j)*(u*v) = (2^i*u)*(2^j*v) := by rw [Nat.pow_add]; ac_rfl
    _ = (3^g*p+c)*(3^h*q+d) := by rw [hp,hq]
    _ = _ := by simp only [Nat.add_mul, Nat.mul_add, Nat.pow_add]; ac_rfl

/-- A target rectangle fuses the original quadratic sources with their actual prefix credits. -/
theorem joinWithCredits (x y u v z s t h gx gy k ex ey a b c d : Nat)
    (hx : run s x = (u,a)) (hy : run t y = (v,b))
    (hu : run h u = (z,c)) (hv : run h v = (z,d))
    (hxa : gx+a = k+ex) (hyb : gy+b = k+ey) (hend : ex+c = ey+d) :
    (run (s+h) x).1 = (run (t+h) y).1 ∧
    gx+(run (s+h) x).2 = gy+(run (t+h) y).2 := by
  rw [appendRun, appendRun, hx, hy]
  simp only [hu, hv, true_and]
  omega

/-- A full affine-family merger removes the selected early factor grade exactly. -/
theorem factorAtReducedState (p w d u k e g h i b : Nat)
    (hp : run i p = (3^e*w+d,k+e)) (hw : run b w = (u,g))
    (hrow : run b (3^e*w+d) = (u,h)) (hgrade : e+h=g) :
    run (i+b) p = ((run b w).1,k+(run b w).2) := by
  rw [appendRun, hp, hw]
  simp only [hrow, Prod.mk.injEq, true_and]
  omega

/-- Clearing exact dyadic/ternary denominators for the nested square calibration. -/
theorem nestedSquareCalibration (i b t k g h : Nat) :
    3^h*((3^k*3^g)^2)*2^(t+2*(i+b)) = 3^(h+2*(k+g))*2^t*((2^i*2^b)^2) := by
  simp only [Nat.pow_add, Nat.pow_mul, Nat.mul_comm 2 (k+g), Nat.mul_comm 2 (i+b),
    Nat.pow_two]
  ac_rfl

#print axioms factorAtReducedState
#print axioms nestedSquareCalibration
#print axioms appendRun
#print axioms productNumerator
#print axioms joinWithCredits
end ConsecutiveProduct
