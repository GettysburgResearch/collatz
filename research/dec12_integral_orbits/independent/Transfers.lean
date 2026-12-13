import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Inductive arithmetic of the separate piece contributions in TRANSFERS.md.
The subsequent Diophantine and weighted estimates remain written.
-/

namespace IntegralOrbits.Transfers

/-- The parameters after pieces totaling j dates and q odd departures
are the combined numerator D, a lift V and an accumulated contribution A. -/
inductive Parts (L : ℕ) : ℕ → ℕ → ℤ → ℤ → ℤ → Prop where
  | start : Parts L 0 0 0 0 0
  | append {j q l r : ℕ} {D V A d v w : ℤ} :
      Parts L j q D V A → j+l ≤ L →
      3^(q+r)*v+d = 2^(L-j)*w →
      Parts L (j+l) (q+r) (3^r*D+2^j*d) (V+2^j*v) (3^r*A+w)

/-- Each new piece contributes its own term. Earlier contributions
are multiplied by the power of three from the new piece. -/
theorem identity {L j q : ℕ} {D V A : ℤ} (h : Parts L j q D V A) :
    3^q*V+D = 2^L*A := by
  induction h with
  | start => simp
  | @append j q l r D V A d v w _ fit eq ih =>
    have hp : (2:ℤ)^j * 2^(L-j) = 2^L := by
      rw [← pow_add, Nat.add_sub_of_le (show j ≤ L by omega)]
    rw [pow_add] at eq ⊢
    have hs : (2:ℤ)^j * (3^q*3^r*v+d) = 2^L*w := by
      rw [eq, ← mul_assoc, hp]
    linarith only [congrArg (fun t : ℤ => t*3^r) ih, hs]

theorem two_three (L q : ℕ) : IsCoprime ((2:ℤ)^L) (3^q) := by
  have h : IsCoprime (2:ℤ) 3 := ⟨-1,1,by decide⟩
  exact h.pow

/-- The source and target corrections are the same integer k,
multiplied by the full powers of two and three respectively. -/
theorem recover {L q : ℕ} {D V A x y : ℤ} (h : Parts L L q D V A)
    (aff : 2^L*y = 3^q*x+D) :
    ∃ k : ℤ, x = V+2^L*k ∧ y = A+3^q*k := by
  have eq : 3^q*(x-V) = 2^L*(y-A) := by linarith only [identity h, aff]
  have dv : (2:ℤ)^L ∣ 3^q*(x-V) := ⟨_, eq⟩
  obtain ⟨k, hk⟩ := (two_three L q).dvd_of_dvd_mul_left dv
  refine ⟨k, by linarith, ?_⟩
  rw [hk] at eq
  apply mul_left_cancel₀ (show (2:ℤ)^L ≠ 0 by exact pow_ne_zero _ (by decide))
  linarith only [eq]

#print axioms identity
#print axioms two_three
#print axioms recover

end IntegralOrbits.Transfers
