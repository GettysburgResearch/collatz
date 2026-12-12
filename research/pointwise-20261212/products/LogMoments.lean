import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
Quantitative separation of integer linear combinations of logarithms.
We first recover the exact integer moments by Taylor expansion. A single
high-order moment then detects the least active ternary valuation.
-/
namespace LogMoments
open Finset
variable {ι : Type*}

def moment (I : Finset ι) (e c : ι → ℤ) (t : ℕ) : ℤ :=
  ∑ i ∈ I, e i * (c i)^t

noncomputable def form (I : Finset ι) (e c : ι → ℤ) (D : ℝ) : ℝ :=
  ∑ i ∈ I, (e i:ℝ)*Real.log (1 - (c i:ℝ)/D)

noncomputable def error (I : Finset ι) (e c : ι → ℤ) (D : ℝ) (n : ℕ) : ℝ :=
  ∑ i ∈ I, |(e i:ℝ)| * (|(c i:ℝ)/D|^(n+1) / (1 - |(c i:ℝ)/D|))

lemma expand (I : Finset ι) (e c : ι → ℤ) (D : ℝ) (n : ℕ)
    (h : ∀ i ∈ I, |(c i:ℝ)/D| < 1) :
    |(∑ j ∈ range n, (moment I e c (j+1):ℝ) / (D^(j+1)*(j+1:ℝ))) +
       form I e c D| ≤ error I e c D n := by
  have id (j : ℕ) :
      (moment I e c (j+1):ℝ) / (D^(j+1)*(j+1:ℝ)) =
      ∑ i ∈ I, (e i:ℝ)*(((c i:ℝ)/D)^(j+1)/(j+1:ℝ)) := by
    unfold moment
    push_cast
    rw [div_eq_mul_inv, Finset.sum_mul]
    apply sum_congr rfl
    intro i _
    rw [div_pow, mul_inv, div_eq_mul_inv, div_eq_mul_inv]
    ring
  simp_rw [id]
  rw [sum_comm]
  simp_rw [← Finset.mul_sum]
  unfold form error
  rw [← sum_add_distrib]
  refine (abs_sum_le_sum_abs _ _).trans ?_
  apply sum_le_sum
  intro i hi
  rw [← mul_add, abs_mul]
  exact mul_le_mul_of_nonneg_left (Real.abs_log_sub_add_sum_range_le (h i hi) n)
    (abs_nonneg _)

lemma recover (I : Finset ι) (e c : ι → ℤ) (D : ℝ) (t : ℕ)
    (hD : 0 < D) (h : ∀ i ∈ I, |(c i:ℝ)/D| < 1)
    (hb : ∀ n : ℕ, 0 < n → n ≤ t →
      (|form I e c D| + error I e c D n) * (D^n*n) < 1) :
    ∀ j : ℕ, j < t → moment I e c (j+1) = 0 := by
  intro j
  induction j using Nat.strong_induction_on with
  | ind j ih =>
    intro hj
    have hr := expand I e c D (j+1) h
    rw [sum_range_succ] at hr
    have hz : (∑ v ∈ range j, (moment I e c (v+1):ℝ) / (D^(v+1)*(v+1:ℝ))) = 0 := by
      refine sum_eq_zero fun v hv => ?_
      have hv' := mem_range.mp hv
      simp only [ih v hv' (by omega), Int.cast_zero, zero_div]
    rw [hz, zero_add] at hr
    have h1 := hb (j+1) (by omega) hj
    push_cast at h1
    have ht : |(moment I e c (j+1):ℝ) / (D^(j+1)*(j+1:ℝ))| ≤
        |form I e c D| + error I e c D (j+1) := by
      let x := (moment I e c (j+1):ℝ) / (D^(j+1)*(j+1:ℝ))
      have hm := abs_sub (x+form I e c D) (form I e c D)
      rw [add_sub_cancel_right] at hm
      exact hm.trans ((add_le_add_left hr _).trans_eq (add_comm _ _))
    have hd : 0 < D^(j+1)*(j+1:ℝ) := by positivity
    rw [abs_div, abs_of_pos hd, div_le_iff₀ hd] at ht
    have hu : |moment I e c (j+1)| < 1 := by exact_mod_cast ht.trans_lt h1
    rw [abs_lt] at hu
    omega

variable [DecidableEq ι]

theorem detect (I : Finset ι) (e c u : ι → ℤ) (b : ι → ℕ) (t : ℕ)
    (he : ∃ i ∈ I, e i ≠ 0)
    (hc : ∀ i ∈ I, c i = 3^(b i)*u i)
    (hu : ∀ i ∈ I, Nat.Coprime 3 (u i).natAbs)
    (hb : Set.InjOn b ↑I)
    (hm : ∀ i ∈ I, (e i).natAbs < 3^t) :
    moment I e c t ≠ 0 := by
  have hs : (I.filter fun i => e i ≠ 0).Nonempty := by
    obtain ⟨i,hi,he⟩ := he
    exact ⟨i,mem_filter.mpr ⟨hi,he⟩⟩
  obtain ⟨i,hi',hmin⟩ := exists_min_image _ b hs
  obtain ⟨hi,hn⟩ := mem_filter.mp hi'
  have hd : (3:ℤ)^((b i+1)*t) ∣ ∑ j ∈ I.erase i, e j * (c j)^t := by
    apply dvd_sum
    intro j hj
    obtain ⟨hne,hj⟩ := mem_erase.mp hj
    by_cases hz : e j = 0
    · rw [hz,zero_mul]
      exact dvd_zero _
    have hl : b i < b j := (hmin j (mem_filter.mpr ⟨hj,hz⟩)).lt_of_ne
      (fun heq => hne (hb hj hi heq.symm))
    rw [hc j hj, mul_pow, ← pow_mul]
    exact (pow_dvd_pow (3:ℤ) (Nat.mul_le_mul_right t hl)).trans
      (dvd_mul_of_dvd_right (dvd_mul_right _ _) _)
  intro hz
  unfold moment at hz
  rw [sum_erase_eq_sub hi,hz,zero_sub,dvd_neg, hc i hi, mul_pow, ← pow_mul,
      Nat.add_mul,one_mul,pow_add,mul_left_comm (e i),
      Int.mul_dvd_mul_iff_left (pow_ne_zero _ (by decide : (3:ℤ)≠0))] at hd
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow, Int.natAbs_mul, Int.natAbs_pow] at hd
  have hd' : 3^t ∣ (e i).natAbs := ((hu i hi).pow t t).dvd_of_dvd_mul_right hd
  exact (hm i hi).not_ge (Nat.le_of_dvd (Int.natAbs_pos.mpr hn) hd')

theorem separate (I : Finset ι) (e c u : ι → ℤ) (b : ι → ℕ) (D : ℝ) (t : ℕ)
    (ht : 0<t) (hD : 0 < D) (h : ∀ i ∈ I, |(c i:ℝ)/D| < 1)
    (hc : ∀ i ∈ I, c i = 3^(b i)*u i)
    (hu : ∀ i ∈ I, Nat.Coprime 3 (u i).natAbs)
    (hb : Set.InjOn b ↑I)
    (hm : ∀ i ∈ I, (e i).natAbs < 3^t)
    (hsmall : ∀ n : ℕ, 0 < n → n ≤ t →
      (|form I e c D| + error I e c D n) * (D^n*n) < 1) :
    ∀ i ∈ I, e i = 0 := by
  intro i hi
  by_contra hf
  have hz := recover I e c D t hD h hsmall (t-1) (by omega)
  rw [Nat.sub_add_cancel ht] at hz
  exact detect I e c u b t ⟨i,hi,hf⟩ hc hu hb hm hz

#print axioms recover
#print axioms detect
#print axioms separate

lemma scalar (D B E x : ℝ) (n t : ℕ) (hd : 0<D) (hb : 1≤B)
    (hx : 0≤x) (he : x≤E) (hf : E≤1/2) (hg : x*D ≤ B)
    (hn : n≤t) : x^(n+1)/(1-x)*(D^n*n) ≤ B^t * E * 2 * t := by
  have hp := (pow_le_pow_left₀ (mul_nonneg hx hd.le) hg n).trans
    (pow_le_pow_right₀ hb hn)
  have hq : 1/(1-x) ≤ 2 := by
    rw [div_le_iff₀ (by linarith : 0 < 1-x)]
    linarith
  calc
    _ = (x*D)^n * x * (1/(1-x)) * n := by rw [pow_succ, mul_pow]; ring
    _ ≤ _ := by
      have hnn : (n:ℝ) ≤ t := by exact_mod_cast hn
      have hd' : 0 < 1-x := by linarith
      have hB : 0 ≤ B := by linarith
      have hE : 0 ≤ E := hx.trans he
      exact mul_le_mul (mul_le_mul (mul_le_mul hp he hx (by positivity)) hq
        (by positivity) (by positivity)) hnn (by positivity) (by positivity)

theorem lower (I : Finset ι) (e c u : ι → ℤ) (b : ι → ℕ) (D B E : ℝ) (t : ℕ)
    (ht : 0<t) (hd : 1 ≤ D) (hB : 1 ≤ B)
    (hc : ∀ i ∈ I, c i = 3^(b i)*u i)
    (hu : ∀ i ∈ I, Nat.Coprime 3 (u i).natAbs)
    (hb : Set.InjOn b ↑I) (hm : ∀ i ∈ I, (e i).natAbs < 3^t)
    (hnz : ∃ i ∈ I, e i ≠ 0)
    (he : ∀ i ∈ I, |(c i:ℝ)/D| ≤ E) (hf : E ≤ 1/2)
    (hg : ∀ i ∈ I, |(c i:ℝ)| ≤ B)
    (hcost : (∑ i ∈ I, |(e i:ℝ)|) * (B^t*E*2*t) ≤ 1/2) :
    1/2 ≤ |form I e c D| * (D^t * t) := by
  by_contra! hv
  have hd' : 0 < D := by linarith
  obtain ⟨i,hi,hei⟩ := hnz
  apply hei
  refine separate I e c u b D t ht hd'
    (fun j hj => (he j hj).trans_lt (by linarith)) hc hu hb hm ?_ i hi
  intro n _ hn
  have hsc : error I e c D n * (D^n*n) ≤ (1:ℝ)/2 := by
    refine le_trans ?_ hcost
    unfold error
    rw [sum_mul, sum_mul]
    apply sum_le_sum
    intro j hj
    rw [mul_assoc]
    apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
    apply scalar _ _ _ _ _ _ hd' hB (abs_nonneg _) (he j hj) hf _ hn
    rw [abs_div, abs_of_pos hd', div_mul_cancel₀ _ hd'.ne']
    exact hg j hj
  have he' := mul_le_mul_of_nonneg_left
    (mul_le_mul (pow_le_pow_right₀ hd hn) (Nat.cast_le.mpr hn)
      (Nat.cast_nonneg n) (pow_nonneg hd'.le t)) (abs_nonneg (form I e c D))
  rw [add_mul]
  linarith

#print axioms lower

end LogMoments
