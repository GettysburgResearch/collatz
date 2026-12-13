import Mathlib.Algebra.Polynomial.Div
import Mathlib.Tactic.Ring

/-! Algebra of the prime-power character argument in PRIMITIVE §2.
We keep integer polynomials as numerator and denominator throughout. -/

namespace PrimePowerDifference
open Polynomial

private theorem shift (M h : ℤ) (P : ℤ[X]) :
    ∃ Q : ℤ[X], P.comp (X + C M * C h) = P + C M * Q := by
  induction P using Polynomial.induction_on with
  | C a => exact ⟨0, by simp⟩
  | add p q hp hq =>
    obtain ⟨u, hu⟩ := hp
    obtain ⟨v, hv⟩ := hq
    exact ⟨u + v, by rw [add_comp, hu, hv]; ring⟩
  | monomial n a ih =>
    obtain ⟨u, hu⟩ := ih
    refine ⟨u * (X + C M * C h) + C a * X ^ n * C h, ?_⟩
    rw [pow_succ, ← mul_assoc, mul_comp, X_comp, hu]
    ring

private theorem expandPower {R : Type*} [CommRing R] (x m h : R) (n : ℕ) :
    ∃ u : R, (x + m*h)^(n+1) = x^(n+1) + m*h*(n+1:ℕ)*x^n + m^2*u := by
  induction n with
  | zero => exact ⟨0, by simp⟩
  | succ n ih =>
    obtain ⟨u, hu⟩ := ih
    refine ⟨(x+m*h)*u+h^2*(n+1:ℕ)*x^n, ?_⟩
    rw [pow_succ (x+m*h), hu]
    push_cast
    ring

/-- The polynomial pair is updated by a multiplicative finite difference
with an additional step M*h. Its order is one plus the length of hs. -/
noncomputable def pair (M start : ℤ) : List ℤ → ℤ[X] × ℤ[X]
  | [] => (X + C M * C start, X)
  | h :: hs =>
    let f := pair M start hs
    (f.1.comp (X + C M * C h) * f.2, f.2.comp (X + C M * C h) * f.1)

def leading (start : ℤ) (hs : List ℤ) : ℤ :=
  (-1)^hs.length * hs.length.factorial * start * hs.prod

private theorem nextLeading (start h : ℤ) (hs : List ℤ) :
    leading start (h :: hs) = -leading start hs * h * (hs.length + 1 : ℕ) := by
  simp only [leading, List.length_cons, Nat.factorial_succ, List.prod_cons, pow_succ]
  push_cast
  ring

private theorem cross (M h : ℤ) (D Q : ℤ[X]) (e n : ℕ)
    (hd : D = X^e*X^(n+1) + C M*Q) :
    let a := X + C M * C h
    ∃ S : ℤ[X], a^e * D - X^e * D.comp a =
      -(C M) * C h * ((n+1 : ℕ) : ℤ[X]) * X^(2*e+n) + (C M)^2 * S := by
  let a := X + C M * C h
  obtain ⟨E, he⟩ := shift M h (X^e)
  rw [pow_comp, X_comp] at he
  obtain ⟨U, hu⟩ := shift M h Q
  obtain ⟨V, hv⟩ := expandPower X (C M) (C h) n
  refine ⟨-X^e*E*C h*((n+1:ℕ) : ℤ[X])*X^n-X^e*a^e*V+E*Q-X^e*U, ?_⟩
  dsimp only [a]
  rw [hd, add_comp, mul_comp, mul_comp, C_comp, pow_comp, pow_comp, X_comp, hv, he, hu]
  ring

/-- A numerator and denominator expansion before evaluating at an integer. -/
theorem expansion (M start : ℤ) (hs : List ℤ) :
    let n := hs.length
    let f := pair M start hs
    ∃ (e : ℕ) (Q R : ℤ[X]),
      f.2 = X^e * X^(n+1) + C M * Q ∧
      f.1 = f.2 + (C M)^(n+1) * (C (leading start hs) * X^e + C M * R) := by
  induction hs with
  | nil => exact ⟨0, 0, 0, by simp [pair], by simp [pair, leading]⟩
  | cons h hs ih =>
    let a := X + C M * C h
    let D := (pair M start hs).2
    let n := hs.length
    let c := C (leading start hs)
    obtain ⟨e, Q, R, hd, hn⟩ := ih
    obtain ⟨U, hu⟩ := shift M h D
    obtain ⟨V, hv⟩ := shift M h R
    obtain ⟨S, hs'⟩ := cross M h D Q e n hd
    change D.comp a = D + C M * U at hu
    change R.comp a = R + C M * V at hv
    change a^e * D - X^e * D.comp a =
      -(C M) * C h * ((n+1 : ℕ) : ℤ[X]) * X^(2*e+n) + (C M)^2 * S at hs'
    change D = X^e*X^(n+1) + C M*Q at hd
    change (pair M start hs).1 = D + (C M)^(n+1) * (c * X^e + C M*R) at hn
    refine ⟨2*e+n, (U+Q)*D + X^e*X^(n+1)*Q +
      D.comp a * (C M)^n * (c*X^e + C M*R), c*S+V*D-R*U, ?_, ?_⟩
    · change D.comp a * (pair M start hs).1 =
          X^(2*e+n)*X^(n+1+1) + C M * _
      rw [hn, hu, hd]
      ring
    · change ((pair M start hs).1).comp a * D =
          D.comp a * (pair M start hs).1 + (C M)^(n+1+1) *
           (C (leading start (h :: hs)) * X^(2*e+n) + C M * _)
      have hc : C (leading start (h :: hs)) = -c * C h * ((n+1:ℕ) : ℤ[X]) := by
        rw [nextLeading, map_mul, map_mul, map_neg, map_natCast]
      have hcc : c.comp a = c := C_comp
      rw [hn, add_comp, mul_comp, pow_comp, C_comp, add_comp, mul_comp,
        mul_comp, hcc, pow_comp, X_comp, C_comp, hv, hc]
      have H : a^e * D = X^e * D.comp a +
          (-(C M) * C h * ((n+1 : ℕ) : ℤ[X]) * X^(2*e+n) + (C M)^2 * S) := by
        rw [← hs']; ring
      calc
        _ = D.comp a * D + (C M)^(n+1) *
            (c * (a^e * D) + C M * (R + C M * V) * D) := by ring
        _ = _ := by rw [H, hu]; ring

/-- One integer identity, valid for every number of differences. At a
unit a the ratio of the two polynomials modulo M^(k+1) is therefore
1 + c M^k / a^k. No factorial is inverted. -/
theorem difference (M start a : ℤ) (hs : List ℤ) :
    let k := hs.length + 1
    let f := pair M start hs
    let c := leading start hs
    M^(k+1) ∣ a^k * eval a f.1 - (a^k + c*M^k) * eval a f.2 := by
  obtain ⟨e,Q,R,hd,hn⟩ := expansion M start hs
  refine ⟨a^(hs.length+1)*eval a R - leading start hs * eval a Q, ?_⟩
  rw [hn, hd]
  simp only [eval_add, eval_mul, eval_pow, eval_X, eval_C]
  ring

#print axioms expansion
#print axioms difference
end PrimePowerDifference
