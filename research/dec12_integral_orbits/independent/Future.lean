import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite implications from FUTURE.md. The choice of the multiplier and
the archimedean estimate from Matveev's theorem remain written inputs.
-/
namespace IntegralOrbits.Future

/-- Multiplier dimension and precision margin, with denominators cleared. -/
theorem gap_budget (s Z n h : ℕ) (hs : 2 ≤ s)
    (hn : n = 64*s*(Z+3)) (hh : h+36*(Z+3) = n) :
    5*(s*(n-h)) < 4*h ∧ (2*s+1)*h+2*s*(4*(Z+3)) ≤ 2*s*n := by
  have eq : n-h = 36*(Z+3) := by omega
  constructor
  · rw [eq]
    have a := Nat.mul_le_mul_right (Z+3) hs
    nlinarith only [hn,hh,a,Nat.zero_le Z]
  · have e : 2*s*(h+36*(Z+3)) = 2*s*n := congrArg (fun v => 2*s*v) hh
    nlinarith only [hn,hh,e,Nat.zero_le Z]

/-- A positive next state forces 2^ℓ to divide the input sum.
This controls even a block whose allowed nominal duration is unbounded. -/
theorem length_trigger (y y' c : ℤ) (L Z R k q ℓ : ℕ)
    (hL : 0 < L) (hR : R ≤ L) (hk : k*L ≤ ℓ+R)
    (pos : 0 < y') (step : 2^ℓ*y' = 3^q*(y+c))
    (bound : y+c ≤ (2:ℤ)^((Z+2)*L)) :
    ℓ ≤ (Z+2)*L ∧ k ≤ Z+3 := by
  have hz : y+c ≠ 0 := by
    intro e
    rw [e, mul_zero] at step
    exact (ne_of_gt (mul_pos (by positivity : (0:ℤ)<2^ℓ) pos)) step
  have hp : 0 < y+c := by
    by_contra! h
    have h₁ := mul_nonpos_of_nonneg_of_nonpos (by positivity : (0:ℤ) ≤ 3^q) h
    have h₂ := mul_pos (by positivity : (0:ℤ) < 2^ℓ) pos
    linarith
  have co : IsCoprime (2:ℤ) 3 := ⟨-1,1,by decide⟩
  have co' : IsCoprime ((2:ℤ)^ℓ) (3^q) := co.pow
  have dvd : (2:ℤ)^ℓ ∣ y+c :=
    co'.dvd_of_dvd_mul_left (by rw [← step]; exact dvd_mul_right _ _)
  have b := Int.le_of_dvd hp dvd
  have h₁ : ℓ ≤ (Z+2)*L := by
    exact (pow_le_pow_iff_right₀ (show (1:ℤ) < 2 by decide)).mp (b.trans bound)
  refine ⟨h₁, ?_⟩
  apply Nat.le_of_mul_le_mul_right _ hL
  rw [show (Z+3)*L = (Z+2)*L+L by ring]
  omega

/-- The coarse upper bound on growth after the clock is controlled. -/
theorem overshoot (y y' c : ℤ) (L Z q ℓ : ℕ)
    (step : 2^ℓ*y' = 3^q*(y+c))
    (rate : (3:ℤ)^q ≤ 2^ℓ*2^((Z+3)*L))
    (bound : y+c ≤ (2:ℤ)^((Z+2)*L)) :
    y' ≤ (2:ℤ)^((2*Z+5)*L) := by
  apply le_of_mul_le_mul_left _ (show (0:ℤ)<2^ℓ by positivity)
  calc
    _ = 3^q*(y+c) := step
    _ ≤ 3^q*2^((Z+2)*L) :=
        mul_le_mul_of_nonneg_left bound (by positivity)
    _ ≤ 2^ℓ*2^((Z+3)*L)*2^((Z+2)*L) :=
        mul_le_mul_of_nonneg_right rate (by positivity)
    _ = _ := by rw [mul_assoc, ← pow_add, show (Z+3)*L+(Z+2)*L = (2*Z+5)*L by ring]

/-- A common local relation determines the state without dividing
inside the integers. -/
theorem determined (c x y v : ℚ) (nz : c ≠ 0)
    (a : c*x = v) (b : c*y = v) : x = y :=
  mul_left_cancel₀ nz (a.trans b.symm)

/-- Rule out the first high state as far as a full future remains. -/
theorem all_low (y : ℕ → ℤ) (B H : ℤ) (l m : ℕ) (start : y 0 ≤ B)
    (jump : ∀ i, i < m → y i ≤ B → y (i+1) ≤ H)
    (windowBound : ∀ j, j+l ≤ m → y j ≤ H → y j ≤ B) :
    ∀ j, j+l ≤ m → y j ≤ B := by
  intro j
  induction j with
  | zero => intro _; exact start
  | succ j ih =>
    intro h
    exact windowBound _ h (jump j (by omega) (ih (by omega)))

/-- Count distinct eligible states using only their future letters. -/
theorem count (r l m : ℕ) (state : Fin (m+1-l) → ℤ)
    (word : Fin (m+1-l) → Fin l → Fin r)
    (distinct : Function.Injective state)
    (rule : ∀ i j, word i = word j → state i = state j) :
    m+1 ≤ l+r^l := by
  have inj : Function.Injective word := by
    intro i j e
    exact distinct (rule i j e)
  have h := Fintype.card_le_of_injective word inj
  simp only [Fintype.card_fun, Fintype.card_fin] at h
  omega

#print axioms gap_budget
#print axioms length_trigger
#print axioms overshoot
#print axioms determined
#print axioms all_low
#print axioms count

end IntegralOrbits.Future
