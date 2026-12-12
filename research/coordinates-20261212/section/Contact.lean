import Budget
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
Finite contact count for the stationary maximum principle in SLOPES.
A family of real tests on a finite closed class has one test per
grid point. Its one-step drops are bounded above by gaps whose
averages are strictly below the local source g. The changes of the
gaps between tests satisfy a second-moment bound.
-/
namespace Erasure.Contact
noncomputable section
open Finset

theorem two_gaps {I : Type} {s : Finset I}
    {w a b : I → ℝ} {L r e g : ℝ}
    (hw : ∀ i ∈ s, 0 ≤ w i)
    (ha : ∀ i ∈ s, 0 ≤ a i) (hb : ∀ i ∈ s, 0 ≤ b i)
    (hL : 0 < L) (hr : 0 < r)
    (ga : (∑ i ∈ s, w i * a i) < g)
    (gb : (∑ i ∈ s, w i * b i) < g)
    (diam : ∀ i ∈ s, |a i - b i| ≤ L*r)
    (cov : e*g*r^2 ≤ ∑ i ∈ s, w i * (a i-b i)^2) :
    e*r < 2*L := by
  have hg : 0 < g := lt_of_le_of_lt
    (sum_nonneg (fun i hi => mul_nonneg (hw i hi) (ha i hi))) ga
  have sumlt : (∑ i ∈ s, w i * (a i-b i)^2) < (2*L)*(g*r) := by
    calc
      _ ≤ ∑ i ∈ s, (w i * a i + w i * b i)*(L*r) := by
          apply sum_le_sum
          intro i hi
          have h := abs_sub_le_iff.mpr (show a i-b i ≤ a i+b i ∧ b i-a i ≤ a i+b i by
            constructor <;> linarith [ha i hi,hb i hi])
          have hh : (a i-b i)^2 ≤ (a i+b i)*(L*r) := by
            rw [←sq_abs, pow_two]
            exact mul_le_mul h (diam i hi) (abs_nonneg _) (add_nonneg (ha i hi) (hb i hi))
          exact (mul_le_mul_of_nonneg_left hh (hw i hi)).trans_eq (by ring)
      _ = ((∑ i ∈ s, w i * a i)+(∑ i ∈ s, w i * b i))*(L*r) := by
          rw [←sum_mul,sum_add_distrib]
      _ < (g+g)*(L*r) := mul_lt_mul_of_pos_right (add_lt_add ga gb) (mul_pos hL hr)
      _ = _ := by ring
  exact lt_of_mul_lt_mul_right (a := g*r) (b := e*r) (c := 2*L)
    (by rw [show e*r*(g*r)=e*g*r^2 by ring]; exact cov.trans_lt sumlt)
    (mul_nonneg hg.le hr.le)

theorem pack {X I : Type} {d K : ℕ}
    (sites good : Finset X) (edges : X → Finset I)
    (next : X → I → X) (weight : X → I → ℝ) (g : X → ℝ)
    (test : (Fin d → Fin K) → X → ℝ)
    (gap : (Fin d → Fin K) → X → I → ℝ) {L e : ℝ}
    (hne : sites.Nonempty) (hL : 0 < L)
    (closed : ∀ x ∈ sites, ∀ i ∈ edges x, next x i ∈ sites)
    (hw : ∀ x ∈ sites, ∀ i ∈ edges x, 0 ≤ weight x i)
    (hs : ∀ x ∈ sites, 0 < g x → x ∈ good)
    (drop : ∀ z, ∀ x ∈ sites, ∀ i ∈ edges x,
      test z x - test z (next x i) ≤ gap z x i)
    (avg : ∀ z, ∀ x ∈ sites, (∑ i ∈ edges x, weight x i * gap z x i) < g x)
    (spread : ∀ z w, z ≠ w → ∀ x ∈ sites, 0 < g x →
      ∃ r : ℝ, 0 < r ∧ 2*L ≤ e*r ∧
      (∀ i ∈ edges x, |gap z x i - gap w x i| ≤ L*r) ∧
      e*g x*r^2 ≤ ∑ i ∈ edges x, weight x i * (gap z x i - gap w x i)^2) :
    K^d ≤ good.card := by
  classical
  have hit : ∀ z, ∃ x ∈ sites, 0 < g x ∧ ∀ i ∈ edges x, 0 ≤ gap z x i := by
    intro z
    obtain ⟨x,hx,hm⟩ := exists_max_image sites (test z) hne
    have hp : ∀ i ∈ edges x, 0 ≤ gap z x i := fun i hi =>
      (sub_nonneg.mpr (hm _ (closed x hx i hi))).trans (drop z x hx i hi)
    have hu := sum_nonneg (s := edges x) (f := fun i => weight x i * gap z x i)
      (fun i hi => mul_nonneg (hw x hx i hi) (hp i hi))
    exact ⟨x,hx,hu.trans_lt (avg z x hx),hp⟩
  choose h hh using hit
  let f : (Fin d → Fin K) → ↥good :=
    fun z => ⟨h z, hs _ (hh z).1 (hh z).2.1⟩
  have hf : Function.Injective f := by
    intro z w he
    have he' : h z = h w := congrArg Subtype.val he
    by_contra hzw
    obtain ⟨xg,xp,xa⟩ := hh z
    obtain ⟨r,hr,hl,hd,hc⟩ := spread z w hzw _ xg xp
    have xb := (hh w).2.2
    rw [←he'] at xb
    exact (not_lt_of_ge hl) (two_gaps (hw _ xg) xa xb hL hr
      (avg z _ xg) (avg w _ xg) hd hc)
  simpa only [Fintype.card_fun,Fintype.card_fin,Fintype.card_coe] using
    Fintype.card_le_of_injective f hf

#print axioms pack
end
end Erasure.Contact
