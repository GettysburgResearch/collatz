import DynamicsReach
import Mathlib.Data.Nat.ModEq

/-!
A shared binary residue pins the two prescribed grades.
The Hellinger deficit of a one-bit bridge controls the square
of the difference of the two conditional probabilities.
-/
namespace BridgeLoss
open DynamicsReach

def itinerary (x : ℕ) : ℕ → List Bool
  | 0 => []
  | k+1 => bit x :: itinerary (T x) k

lemma legal {x : ℕ} {w : List Bool} (dvd : 2^w.length ∣ num x w) :
    itinerary x w.length = w := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    have hb : a = bit x := by
      by_contra ne
      have d : 2 ∣ num x (a::w) := (dvd_pow_self _ (by simp)).trans dvd
      exact absurd (Nat.mod_eq_zero_of_dvd d) (by rw [mismatch x a w ne]; decide)
    subst a
    rw [List.length_cons, pow_succ',correct] at dvd
    rw [List.length_cons, itinerary, ih (Nat.dvd_of_mul_dvd_mul_left (by decide : 0 < 2) dvd)]

theorem output {x X U k c : ℕ} {w : List Bool}
    (len : w.length = k) (out : num x w = c)
    (slope : 3^grade w*X ≡ 3^grade w*x+U [MOD 2^k])
    (shared : 2^k ∣ c+U) :
    itinerary X k = w := by
  have h : num X w ≡ c+U [MOD 2^k] := by
    rw [← out, num, num, add_right_comm (3^grade w*x)]
    exact slope.add_right _
  have dd : 2^k ∣ num X w := (h.dvd_iff (dvd_refl _)).mpr shared
  rw [← len]
  exact legal (by rw [len]; exact dd)

theorem collision {x X y Y U k c : ℕ} {w z : List Bool}
    (lw : w.length = k) (lz : z.length = k)
    (ow : num x w = c) (oz : num y z = c)
    (sx : 3^grade w*X ≡ 3^grade w*x+U [MOD 2^k])
    (sy : 3^grade z*Y ≡ 3^grade z*y+U [MOD 2^k])
    (shared : 2^k ∣ c+U) :
    grade (itinerary X k) = grade w ∧ grade (itinerary Y k) = grade z := by
  rw [output lw ow sx shared,output lz oz sy shared]
  simp

/-- Two consecutive choices of the first residue, under an even grade gap. -/
theorem matching {a b c d : ℕ}
    (mix : a%2 ≠ b%2) (flip1 : c%4 = (a+1)%4)
    (flip2 : d%4 = (b+1)%4) : T a % 2 = T b % 2 ∨ T c % 2 = T d % 2 := by
  have next (x : ℕ) : T x % 2 = (x % 4) / 2 := by
    unfold T
    split_ifs <;> omega
  rw [next,next,next,next,flip1,flip2]
  rw [Nat.add_mod a 1 4, Nat.add_mod b 1 4]
  have ha : a%2 = (a%4)%2 := by omega
  have hb : b%2 = (b%4)%2 := by omega
  rw [ha,hb] at mix
  have ca := Nat.mod_lt a (by decide : 0 < 4)
  have cb := Nat.mod_lt b (by decide : 0 < 4)
  generalize a % 4 = i, b % 4 = j at *
  have si : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  have sj : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases si with rfl | rfl | rfl | rfl <;> rcases sj with rfl | rfl | rfl | rfl <;> first | decide | exact absurd (by decide) mix

theorem hellinger (a b : ℝ) (na : 0 ≤ a) (nb : 0 ≤ b)
    (ua : a ≤ 1) (ub : b ≤ 1) :
    (a-b)^2 ≤ 8*(1-Real.sqrt a * Real.sqrt b -
                     Real.sqrt (1-a)*Real.sqrt (1-b)) := by
  have sa := Real.sq_sqrt na
  have sb := Real.sq_sqrt nb
  have sc := Real.sq_sqrt (sub_nonneg.mpr ua)
  have sd := Real.sq_sqrt (sub_nonneg.mpr ub)
  have l : (Real.sqrt a+Real.sqrt b)^2 ≤ 4 := by
    nlinarith [sq_nonneg (Real.sqrt a-Real.sqrt b)]
  calc
    _ = (Real.sqrt a+Real.sqrt b)^2*(Real.sqrt a-Real.sqrt b)^2 := by
      rw [← mul_pow, ← sq_sub_sq, sa,sb]
    _ ≤ 4*(Real.sqrt a-Real.sqrt b)^2 := by gcongr
    _ ≤ _ := by nlinarith [sq_nonneg (Real.sqrt (1-a) - Real.sqrt (1-b))]

/-- In (9), remove the common source term after aligning
the two residual counts. All scaling factors have been separated. -/
theorem aligned (x y u p q r E F t a b : ℚ) :
    (p*(t*x+u)+q*E+a)-(p*(t*y+u)+r*F+b)
      = p*t*(x-y)+(q*E-r*F)+(a-b) := by ring

end BridgeLoss
#print axioms BridgeLoss.legal
#print axioms BridgeLoss.output
#print axioms BridgeLoss.collision
#print axioms BridgeLoss.matching
#print axioms BridgeLoss.hellinger
#print axioms BridgeLoss.aligned
