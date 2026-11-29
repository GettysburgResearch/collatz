import Std

namespace TranslatedCoset

-- The public S-unit theorem and all distribution assertions remain written results.
-- Here P=2^A, Q=3^d and B=3^(d-1)+J in rational arithmetic.
theorem translated_word (P Q B c x y : Rat) (h : P*y=Q*x+B) :
    P*(y+c)=Q*(x+c)+B+c*(P-Q) := by grind

theorem separated_terms (P H J c x y : Rat) (h : P*y=(3*H)*x+H+J) :
    P*(y+c)=(3*H)*(x+c)+J+c*P+H*(1-3*c) := by grind

theorem resonant_iff (P Q B c x y : Rat) (h : P*y=Q*x+B) :
    P*(y+c)=Q*(x+c) ↔ P*(-c)=Q*(-c)+B := by grind

theorem cancel_distinguished_forces_rise (P H c : Rat) (positive : 0 < c)
    (first : 0 < H) (deleted : c*P ≤ H*(3*c-1)) : P < 3*H := by
  by_cases good : P < 3*H
  · exact good
  · have falseBound : 3*H ≤ P := by grind
    have bound := Rat.mul_le_mul_of_nonneg_left falseBound (Rat.le_of_lt positive)
    grind

theorem unit_interval_edge (P c : Rat) (P2 : 2 ≤ P) (c0 : 0 < c) (c1 : c < 1) :
    0 < 1+c*(P-3) := by
  have bound : c*2 ≤ c*P := Rat.mul_le_mul_of_nonneg_left P2 (Rat.le_of_lt c0)
  grind

#print axioms translated_word
#print axioms separated_terms
#print axioms resonant_iff
#print axioms cancel_distinguished_forces_rise
#print axioms unit_interval_edge

end TranslatedCoset
