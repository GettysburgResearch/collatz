import Std

set_option exponentiation.threshold 400

namespace StaircaseAffine

def iterateAffine (slope offset : Rat) : Nat → Rat → Rat
  | 0, x => x
  | k+1, x => slope * iterateAffine slope offset k x + offset

theorem power_about_fixed (slope offset center x : Rat)
    (fixed : slope * center + offset = center) (n : Nat) :
    iterateAffine slope offset n x = center + slope^n * (x-center) := by
  induction n with
  | zero => simp [iterateAffine]; grind
  | succ n ih =>
    rw [iterateAffine, ih, Rat.pow_succ]
    grind

theorem bridge_in_centered_coordinates (d b c c' t x : Rat) :
    d*(c+t*x)+b-c' = (d*t)*x+(d*c+b-c') := by grind

theorem suffix_valuation_separation (L i j : Nat)
    (ij : i < j) (jl : j < L) : ¬ L ∣ j-i := by
  intro dvd
  have pos : 0 < j-i := by omega
  have le := Nat.le_of_dvd pos dvd
  omega

theorem finite_telescope (u incr : Nat → Rat)
    (step : ∀ n, u (n+1) = u n + incr n) (n : Nat) :
    u n = u 0 + (List.ofFn (fun i : Fin n => incr i.val)).sum := by
  induction n with
  | zero => simp; grind
  | succ n ih =>
    rw [step, ih, List.ofFn_succ_last, List.sum_append]
    simp [Rat.add_assoc]; grind

theorem universal_irrationality_certificates :
    (3:Nat)^200 < 2^317 ∧ 5*72^2 < 161^2 ∧ 73861*200 < (48*200-1)*1539 := by
  decide

theorem lifted_first_hit_difference (a β t h y d : Rat)
    (source : a*t=y-β) (corrected : a*h=y+d) : a*(h-t)=β+d := by
  grind

#print axioms power_about_fixed
#print axioms bridge_in_centered_coordinates
#print axioms suffix_valuation_separation
#print axioms finite_telescope
#print axioms universal_irrationality_certificates
#print axioms lifted_first_hit_difference

end StaircaseAffine
