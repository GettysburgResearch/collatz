import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! The finite packing and drift argument of BLOCKS.
Offsets are real. The two children share a single choice of bit across
all starts. The orientation of this bit can vary arbitrarily by branch. -/
namespace OrdinaryDescent.Packing
open Finset

noncomputable section
abbrev Arm := ℕ × ℝ

def Valid (s : Finset Arm) (t : ℕ) : Prop :=
  (∀ a ∈ s, a.1 ≤ t ∧ 0 ≤ a.2) ∧
    ∀ a ∈ s, ∀ b ∈ s, a.1 = b.1 → ∃ z : ℤ, a.2 - b.2 = z

def weight (a : Arm) := Real.sqrt a.2

def mass (s : Finset Arm) := ∑ a ∈ s, weight a

def step (a : Arm) (e : Bool) : Arm :=
  if e then (a.1 + 1, (3*a.2+1)/2) else (a.1, a.2/2)

def child (s : Finset Arm) (f : Arm → Bool) : Finset Arm :=
  s.image (fun a => step a (f a))

theorem small {s : Finset Arm} {t : ℕ} (v : Valid s t) (L : ℕ) :
    (s.filter fun a => a.2 ≤ (L : ℝ)).card ≤ (t+1)*(L+1) := by
  have inj : Set.InjOn (fun a : Arm => (a.1,⌊a.2⌋₊))
      ↑(s.filter fun a => a.2 ≤ (L : ℝ)) := by
    intro a ha b hb he
    obtain ⟨ha,_⟩ := mem_filter.mp ha
    obtain ⟨hb,_⟩ := mem_filter.mp hb
    obtain ⟨eq,fl⟩ := Prod.mk.inj he
    obtain ⟨z,hz⟩ := v.2 a ha b hb eq
    have h1 := Nat.floor_le (v.1 a ha).2
    have h2 := Nat.floor_le (v.1 b hb).2
    have h3 := Nat.lt_floor_add_one a.2
    have h4 := Nat.lt_floor_add_one b.2
    rw [fl] at h1 h3
    have u : (z : ℝ) < 1 := by linarith
    have l : -(1 : ℝ) < z := by linarith
    have uu : z < 1 := by exact_mod_cast u
    have ll : -1 < z := by exact_mod_cast l
    have : z = 0 := by omega
    rw [this,Int.cast_zero] at hz
    exact Prod.ext eq (sub_eq_zero.mp hz)
  have into : Set.MapsTo (fun a : Arm => (a.1,⌊a.2⌋₊))
      ↑(s.filter fun a => a.2 ≤ (L : ℝ))
      ↑((range (t+1)) ×ˢ (range (L+1))) := by
    intro a ha
    obtain ⟨ha,hl⟩ := mem_filter.mp ha
    have h := Nat.floor_le_floor hl
    rw [Nat.floor_natCast] at h
    exact mem_product.mpr ⟨mem_range.mpr (Nat.lt_succ_of_le (v.1 a ha).1),
      mem_range.mpr (Nat.lt_succ_of_le h)⟩
  simpa only [card_product,card_range] using card_le_card_of_injOn _ into inj

theorem pack {s : Finset Arm} {t : ℕ} (v : Valid s t) :
    (s.card : ℝ) ≤ 10001 * (t+1 : ℝ) + mass s / 100 := by
  let P : Arm → Prop := fun a => a.2 ≤ ((10000 : ℕ) : ℝ)
  let : DecidablePred P := fun a => inferInstanceAs (Decidable (a.2 ≤ ((10000 : ℕ) : ℝ)))
  have low : ((s.filter P).card : ℝ) ≤ ((t : ℝ)+1) * (10000+1) := by
    exact_mod_cast small v 10000
  have hi : ∑ _a ∈ s.filter (fun a => ¬P a), (100 : ℝ) ≤ mass s := by
    refine (sum_le_sum (g:=weight) ?_).trans (sum_le_sum_of_subset_of_nonneg
      (filter_subset _ _) (fun a _ _ => Real.sqrt_nonneg _))
    intro a ha
    apply Real.le_sqrt_of_sq_le
    have h := lt_of_not_ge (mem_filter.mp ha).2
    norm_num at h ⊢
    exact h.le
  rw [sum_const,nsmul_eq_mul] at hi
  have card := congrArg (Nat.cast : ℕ → ℝ) (Finset.card_filter_add_card_filter_not (s := s) P)
  rw [Nat.cast_add] at card
  linarith

theorem step_cost (a : Arm) (h : 0 ≤ a.2) (e : Bool) :
    weight (step a e) + weight (step a (!e)) ≤
      194/100 * weight a + 1 := by
  have lo : Real.sqrt (a.2/2) ≤ 71/100 * Real.sqrt a.2 := by
    refine Real.sqrt_le_iff.mpr ⟨by positivity, ?_⟩
    rw [mul_pow,Real.sq_sqrt h]
    linarith
  have hi : Real.sqrt ((3*a.2+1)/2) ≤ 123/100 * Real.sqrt a.2 + 1 := by
    refine Real.sqrt_le_iff.mpr ⟨by positivity, ?_⟩
    nlinarith [Real.sq_sqrt h,Real.sqrt_nonneg a.2]
  cases e <;> simp only [step,weight,Bool.not_false,Bool.not_true,ite_true, Bool.false_eq_true,ite_false] <;> linarith

theorem image (s : Finset Arm) (f : Arm → Bool) :
    mass (child s f) ≤ ∑ a ∈ s, weight (step a (f a)) :=
  sum_image_le_of_nonneg (fun _ _ => Real.sqrt_nonneg _)

theorem drift {s : Finset Arm} {t : ℕ} (v : Valid s t) (f : Arm → Bool) :
    (mass (child s f) + mass (child s fun a => !(f a))) / 2 ≤
      (98/100) * mass s + 10001 * (t+1 : ℝ) := by
  have h := add_le_add (image s f) (image s fun a => !(f a))
  rw [←sum_add_distrib] at h
  have w : mass (child s f) + mass (child s fun a => !(f a)) ≤
      ∑ a ∈ s, (194/100 * weight a + 1) :=
    h.trans (sum_le_sum (fun a ha => step_cost a (v.1 a ha).2 (f a)))
  rw [sum_add_distrib,←mul_sum,sum_const,nsmul_eq_mul,mul_one] at w
  change _ ≤ _ * mass s + _ at w
  have c : 0 ≤ (t : ℝ) := by positivity
  linarith [pack v]

end
end OrdinaryDescent.Packing

#print axioms OrdinaryDescent.Packing.small
#print axioms OrdinaryDescent.Packing.pack
#print axioms OrdinaryDescent.Packing.step_cost
#print axioms OrdinaryDescent.Packing.drift
