import Std

namespace BalancedRectangle

def star (x y : Int) : Int := 3*x*y+x+y

theorem star_factor (x y : Int) :
    3*star x y+1=(3*x+1)*(3*y+1) := by
  unfold star
  grind

theorem rectangle (x y h k : Int) :
    star x y * star (x+h) (y+k) + h*k =
      star x (y+k) * star (x+h) y := by
  unfold star
  grind

def pool (x y : Int) := star x y * star (x+2) (y+2)

-- With x=1+2u, y=1+2v, the exact finite difference after dividing by
-- four is (u-w) times an odd integer. This is stronger than a derivative test.
theorem odd_coset_difference (u w v : Int) :
    ∃ j : Int, pool (1+2*u) (1+2*v) - pool (1+2*w) (1+2*v)
                 = 4*(u-w)*(2*j+1) := by
  refine ⟨18*v*v*u + 18*v*v*w + 42*v*u + 42*v*w + 20*u + 20*w
           + 42*v*v + 97*v + 45, ?_⟩
  unfold pool star
  grind

theorem holding_center (x m p : Int) (h : 3*m = p-1) :
    3*(p*x+m)+1=p*(3*x+1) := by grind

#print axioms star_factor
#print axioms rectangle
#print axioms odd_coset_difference
#print axioms holding_center
end BalancedRectangle
