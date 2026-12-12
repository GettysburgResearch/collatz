import Charge

/-!
# Exact harmonic transport with an arbitrary mark

These are the finite equalities and estimates underlying LATE.
The mark need not be constant on orbits. All errors from passing
to the mark one step later are kept in the equation.
-/
noncomputable section
namespace MarkTransport
open OrdinaryWindow OrdinaryCharge Finset
open OrdinaryHardy (b)

def term (F : ℕ → ℝ) (x : ℕ) := F x / (x:ℝ)
def obs (F : ℕ → ℝ) := total (term F)
def score (F : ℕ → ℝ) := total (fun i => b i * F i)
def loss (F : ℕ → ℝ) := total (fun i => (F i - F (step i)) / (i:ℝ))
def width (F : ℕ → ℝ) (Y : ℕ) := obs F (2*Y) - obs F Y
def bank (F : ℕ → ℝ) (Y : ℕ) := width F (3*Y) + width F (4*Y) + width F (5*Y)

theorem shift (F : ℕ → ℝ) (n : ℕ) :
    2 * score F (3*n) = 2*obs (F ∘ step) (2*n) - obs F n - obs F (3*n) := by
  induction n with
  | zero => simp [score,obs,total]
  | succ n ih =>
    have he : 2 * term (F ∘ step) (2*n+2) = term F (n+1) := by
      have e : (F ∘ step) (2*n+2) = F (n+1) := by
        rw [Function.comp_apply, show step (2*n+2) = n+1 by unfold step; split <;> omega]
      unfold term
      rw [e]
      push_cast
      rw [show (2:ℝ)*n+2 = 2*(n+1) by ring]
      field_simp
    have hs : ∀ i, i % 3 ≠ 2 → 2 * (b i * F i) = -term F i := by
      intro i hi
      rw [b, ite_eq_right hi, term]
      ring
    have h2 : 2 * (b (3*n+2) * F (3*n+2)) =
        2 * term (F ∘ step) (2*n+1) - term F (3*n+2) := by
      have e : (F ∘ step) (2*n+1) = F (3*n+2) := by
        rw [Function.comp_apply, show step (2*n+1) = 3*n+2 by unfold step; split <;> omega]
      unfold term
      rw [e, b, ite_eq_left (show (3*n+2)%3 = 2 by omega)]
      push_cast
      rw [show (2:ℝ) * (3*n+2)-1 = 3*(2*n+1) by ring]
      field_simp
    have h1 := hs (3*n+1) (by omega)
    have h3 := hs (3*n+3) (by omega)
    unfold obs score at *
    rw [show 3*(n+1) = 3*n+3 by omega, show 2*(n+1)=2*n+2 by omega]
    simp only [show 3*n+3 = (3*n+2)+1 by rfl, show 3*n+2 = (3*n+1)+1 by rfl,
               show 2*n+2 = (2*n+1)+1 by rfl, more]
    linarith

theorem transport (F : ℕ → ℝ) (Y : ℕ) :
    2*obs F (2*Y)-obs F Y-obs F (3*Y) = 2*score F (3*Y)+2*loss F (2*Y) := by
  have e : loss F (2*Y) = obs F (2*Y) - obs (F ∘ step) (2*Y) := by
    unfold loss obs total term
    simp only [Function.comp_apply, sub_div, sum_sub_distrib]
  linarith only [e,shift F Y]

theorem bounds (F : ℕ → ℝ) (r δ : ℝ)
    (h : ∀ i, 0 < i → F (step i) ≤ F i ∧ F i ≤ (1+r)*F (step i)+δ)
    (Y : ℕ) :
    0 ≤ loss F Y ∧
    loss F Y ≤ r*obs (F ∘ step) Y + δ*total (fun i => 1/(i:ℝ)) Y := by
  constructor
  · unfold loss total
    apply sum_nonneg
    intro i hi
    exact div_nonneg (sub_nonneg.mpr (h i (mem_Icc.mp hi).1).1) (Nat.cast_nonneg _)
  · unfold loss obs total term
    rw [mul_sum,mul_sum,← sum_add_distrib]
    apply sum_le_sum
    intro i hi
    simp only [Function.comp_apply, ← mul_div_assoc, ← add_div]
    apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
    linarith only [(h i (mem_Icc.mp hi).1).2]

lemma short (F : ℕ → ℝ) (Y : ℕ) :
    obs F (4*Y)-obs F (3*Y) =
      width F (2*Y)-width F Y+2*score F (3*Y)+2*loss F (2*Y) := by
  unfold width
  rw [show 2*(2*Y) = 4*Y by omega]
  linarith only [transport F Y]

lemma mono (F : ℕ → ℝ) (hf : ∀ i, 0 < i → 0 ≤ F i) {i j : ℕ} (le : i ≤ j) :
    obs F i ≤ obs F j := by
  induction j, le using Nat.le_induction with
  | base => exact le_rfl
  | succ j _ ih =>
    unfold obs at *
    rw [more]
    exact ih.trans (le_add_of_nonneg_right
      (div_nonneg (hf _ (by omega)) (Nat.cast_nonneg _)))

theorem three (F : ℕ → ℝ) (hf : ∀ i, 0 < i → 0 ≤ F i) (Y : ℕ) :
    width F (9*Y) ≤ bank F (2*Y) - bank F Y +
      2*(score F (9*Y)+score F (12*Y)+score F (15*Y)) +
      2*(loss F (6*Y)+loss F (8*Y)+loss F (10*Y)) := by
  have a := short F (3*Y)
  have b' := short F (4*Y)
  have c := short F (5*Y)
  have u := mono F hf (show 15*Y ≤ 16*Y by omega)
  have v := mono F hf (show 18*Y ≤ 20*Y by omega)
  unfold bank
  rw [show width F (9*Y) = obs F (18*Y) - obs F (9*Y) by unfold width; ring_nf]
  simp only [← Nat.mul_assoc] at *
  norm_num at a b' c ⊢
  linarith only [a,b',c,u,v]

end MarkTransport

#print axioms MarkTransport.shift
#print axioms MarkTransport.transport
#print axioms MarkTransport.bounds
#print axioms MarkTransport.three

