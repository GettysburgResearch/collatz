import Std

namespace CollatzHorizon.Dilates

theorem alignFirst (p q b c m : Int) :
    p * ((p-q)*m+b-c) + (p*c-q*b) = (p-q)*(p*m+b) := by
  grind

theorem alignSecond (p q b c m : Int) :
    q * ((p-q)*m+b-c) + (p*c-q*b) = (p-q)*(q*m+c) := by
  grind

theorem affineIndexInjective (p q b c : Int) (hpq : p > q) :
    Function.Injective (fun m : Int => (p-q)*m+b-c) := by
  intro m n h
  change (p-q)*m+b-c = (p-q)*n+b-c at h
  have hz : p-q ≠ 0 := by omega
  have heq : (p-q)*m=(p-q)*n := by omega
  exact Int.eq_of_mul_eq_mul_left hz heq

end CollatzHorizon.Dilates
