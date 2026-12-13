import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite steps in POWERS.md. The polynomial module arguments, the
factor height bound and the asymptotic choices remain written proofs.
-/
namespace IntegralOrbits.Powers

/-- A single grouped monomial, after clearing denominators. -/
theorem regroup (D e : ℕ) (hD : 0 < D) :
    2^(e%D)*3^(D-e%D)*2^(D*(e/D))*3^(e%D) = 3^D * 2^e := by
  calc
    _ = 3^(D-e%D)*3^(e%D) * (2^(e%D)*2^(D*(e/D))) := by ring
    _ = _ := by
      rw [← pow_add, ← pow_add, Nat.sub_add_cancel (Nat.mod_lt e hD).le,
        Nat.mod_add_div]

/-- If a projection onto k coordinates separates every fibre, a
box size R^u and an output alphabet R^(u+3) force (3). -/
theorem projection_count {R m k u h : ℕ} (hR : 1 < R)
    (f : (Fin m → Fin (R^u)) → (Fin h → Fin (R^(u+3))))
    (g : (Fin m → Fin (R^u)) → (Fin k → Fin (R^u)))
    (sep : ∀ x y, f x = f y → g x = g y → x = y) :
    u*m ≤ (u+3)*h + u*k := by
  let F := fun x => (f x, g x)
  have inj : Function.Injective F := by
    intro x y he
    exact sep x y (congrArg Prod.fst he) (congrArg Prod.snd he)
  have hc := Fintype.card_le_of_injective F inj
  simp only [Fintype.card_prod, Fintype.card_fun, Fintype.card_fin] at hc
  rw [← pow_mul, ← pow_mul, ← pow_mul, ← pow_add] at hc
  exact (Nat.pow_le_pow_iff_right hR).mp hc

/-- Deduce the two estimates in (6) from the row degree bound.
Here the integer error E absorbs the degree rounding and the loss
in the coefficient dimension. -/
theorem degree_comparison (h n v d s E : ℚ)
    (hv : v ≤ h) (row : n+h-v ≤ h-d+E) (hd : s*h-E ≤ d) :
    n ≤ (1-s)*h + 2*E ∧ s*h+n-2*E ≤ v := by
  constructor <;> linarith

/-- The lower margin for the binary valuation test. -/
theorem binary_margin (h n v s E : ℚ)
    (hs : 0 ≤ s) (hu : s ≤ 1)
    (top : n ≤ (1-s)*h+E) (valuation : s*h+n-E ≤ v) :
    n + (2*s-1)*h - E ≤ s*v := by
  have a := mul_le_mul_of_nonneg_left valuation hs
  have b := mul_le_mul_of_nonneg_left top (sub_nonneg.mpr hu)
  linarith

/-- Real smallness then forces the degree and the order as in (7). -/
theorem pinning (h n v s E F : ℚ)
    (hs : 1/2 ≤ s) (hu : s ≤ 1)
    (he : 0 ≤ E) (hf : 0 ≤ F)
    (valuation : s*h+n-E ≤ v)
    (real_bound : (1-s)*v-F ≤ n) :
    (1-s)*h-2*E-2*F ≤ n ∧ h-3*E-2*F ≤ v := by
  have a := mul_le_mul_of_nonneg_left valuation (sub_nonneg.mpr hu)
  have b := mul_le_mul_of_nonneg_right hs he
  have c := mul_le_mul_of_nonneg_right hs hf
  have p : (1-s)*h-2*E-2*F ≤ n := by
    apply le_of_mul_le_mul_left _ (show 0 < s by linarith)
    linarith
  exact ⟨p, by linarith⟩

/-- The common rational approximants at nearby orders coincide
once the order exceeds the sum of their degrees. -/
theorem order_comparison (h h' n n' v v' a E F : ℚ)
    (ha : 0 ≤ a) (ha' : a ≤ 3/8)
    (hh : 0 ≤ h) (mono : h ≤ h') (near : h' ≤ 3*h/2)
    (d₁ : n ≤ a*h+E) (d₂ : n' ≤ a*h'+E)
    (o₁ : h-3*E-2*F ≤ v) (o₂ : h'-3*E-2*F ≤ v')
    (err : 5*E+2*F < h/16) :
    n+n' < min v v' := by
  have a₁ := mul_le_mul_of_nonneg_left near ha
  have a₂ := mul_le_mul_of_nonneg_right ha' hh
  rw [lt_min_iff]
  constructor <;> linarith

#print axioms regroup
#print axioms projection_count
#print axioms degree_comparison
#print axioms binary_margin
#print axioms pinning
#print axioms order_comparison

end IntegralOrbits.Powers
