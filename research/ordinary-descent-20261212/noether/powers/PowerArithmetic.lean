module
public import PowerArray
public import DiophantineApproximation.RationalPlaces
public import DiophantineApproximation.SAdicHeight
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import DiophantineApproximation.SubspaceTheorem

@[expose] public section

/-!
This module uses Ralf Stephan's Subspace-Theorems at 30cdebc.
The passage from projective to integral heights follows the argument of
DiophantineApproximation/RepetitionSubspaces.lean, with different forms at 3.
-/

open Module Finset Height NumberField
open scoped Classical
noncomputable section
namespace PowerChanges
namespace Arithmetic

def two : Nat.Primes := ⟨2,Nat.prime_two⟩
def three : Nat.Primes := ⟨3,Nat.prime_three⟩

private theorem sep23 :
    (Rat.finitePlace two).1 ≠ (Rat.finitePlace three).1 := by
  intro h
  have he := Rat.finitePlace_injective (Subtype.ext h)
  exact (by decide : two ≠ three) he

private theorem sepInf :
    Rat.infinitePlace.1 ≠ (Rat.finitePlace three).1 := by
  rw [Rat.finitePlace_val]
  exact Rat.infinitePlace_val_ne_padic three

variable {I : Type} [Fintype I]

def diff (k : I) (x : I → ℤ) (i : I) : ℤ := if i = k then x i else x i - x k

def tilt (k i : I) : Dual ℚ (I → ℚ) :=
  if i = k then LinearMap.proj i else
    (LinearMap.proj i : Dual ℚ (I → ℚ)) - (LinearMap.proj k : Dual ℚ (I → ℚ))

theorem tilt_independent (k : I) : LinearIndependent ℚ (tilt k) := by
  rw [Fintype.linearIndependent_iff]
  intro a ha j
  have hh (x : I → ℚ) : ∑ i, a i * tilt k i x = 0 := by
    have e := congrArg (fun f : Dual ℚ (I → ℚ) ↦ f x) ha
    simpa [LinearMap.sum_apply] using e
  by_cases hj : j = k
  · subst j
    have h : ∀ i, tilt k i (fun _ ↦ 1) = if i = k then 1 else 0 := by
      intro i
      unfold tilt
      split_ifs <;> simp
    simpa [h,mul_ite] using hh (fun _ ↦ 1)
  · have h : ∀ i, tilt k i (Pi.single j 1) = if i = j then 1 else 0 := by
      intro i
      unfold tilt
      split_ifs <;> simp_all
    simpa [h,mul_ite] using hh (Pi.single j 1)

def forms (k : I) (v : AbsoluteValue ℚ ℝ) (i : I) : Dual ℚ (I → ℚ) :=
  if v = (Rat.finitePlace three).1 then tilt k i else LinearMap.proj i

theorem forms_independent (k : I) (v : AbsoluteValue ℚ ℝ) :
    LinearIndependent ℚ (forms k v) := by
  by_cases he : v = (Rat.finitePlace three).1
  · rw [show forms k v = tilt k by funext i; rw [forms,ite_eq_left he]]
    exact tilt_independent k
  · rw [show forms k v = (fun i ↦ (LinearMap.proj i : Dual ℚ (I → ℚ))) by
      funext i; rw [forms,ite_eq_right he]]
    rw [Fintype.linearIndependent_iff]
    intro c hc j
    have ht := congrArg (fun f : Dual ℚ (I → ℚ) ↦ f (Pi.single j 1)) hc
    simpa [LinearMap.sum_apply,Pi.single_apply] using ht

def localSize (p : Nat.Primes) (x : ℤ) : ℝ := Rat.finitePlace p (x:ℚ)

def volume (k : I) (x : I → ℤ) : ℝ :=
  (∏ i, |(x i : ℝ)|) * ((∏ i, localSize two (x i)) *
    ∏ i, localSize three (diff k x i))

def size (x : I → ℤ) : ℝ := ⨆ i, |(x i : ℝ)|

def floorSize (p : Nat.Primes) (x : I → ℤ) : ℝ := ⨆ i, localSize p (x i)

def line (x : I → ℤ) : I → ℚ := fun i ↦ (x i : ℚ)

theorem height_bound (x : I → ℤ) (hx : line x ≠ 0)
    (S : Finset (FinitePlace ℚ)) :
    mulHeight (line x) ≤ size x * ∏ v ∈ S, ⨆ i, v (line x i) := by
  let M : FinitePlace ℚ → ℝ := fun v ↦ ⨆ i, v (line x i)
  have hf : Function.HasFiniteMulSupport M :=
    NumberField.FinitePlace.hasFiniteMulSupport_iSup hx
  let t := S ∪ hf.toFinset
  have hts : Function.mulSupport M ⊆ (t : Set (FinitePlace ℚ)) :=
    fun v hv ↦ mem_union.mpr (Or.inr (hf.mem_toFinset.mpr hv))
  have hlo : ∀ v ∈ t, 0 ≤ M v := fun v _ ↦ Real.iSup_nonneg
    (fun i ↦ AbsoluteValue.nonneg _ _)
  have hhi : ∀ v ∈ t, v ∉ S → M v ≤ 1 := fun v _ _ ↦
    Real.iSup_le (fun i ↦ v.apply_intCast_le_one (x i)) zero_le_one
  have hprod : (∏ᶠ v, M v) ≤ ∏ v ∈ S, M v := by
    rw [finprod_eq_finsetProd_of_mulSupport_subset M hts]
    exact prod_le_prod_of_subset_of_le_one₀ subset_union_left hlo hhi
  have he : (default : InfinitePlace ℚ) = Rat.infinitePlace := Subsingleton.elim _ _
  rw [NumberField.mulHeight_eq hx,Fintype.prod_unique,he,
    NumberField.InfinitePlace.IsReal.mult_eq_one Rat.isReal_infinitePlace,pow_one]
  have hsup : (⨆ i, Rat.infinitePlace (line x i)) = size x := by
    simp only [line,size,Rat.infinitePlace_apply,Rat.cast_abs,Rat.cast_intCast]
  rw [hsup]
  exact mul_le_mul_of_nonneg_left hprod (Real.iSup_nonneg fun _ ↦ abs_nonneg _)

theorem height_le (x : I → ℤ) (hx : line x ≠ 0) : mulHeight (line x) ≤ size x := by
  simpa using height_bound x hx ∅

omit [Fintype I] in
theorem eval₃ (k i : I) (x : I → ℤ) :
    forms k (Rat.finitePlace three).1 i (line x) = (diff k x i : ℚ) := by
  simp only [forms,ite_true,tilt,diff]
  split_ifs <;> simp [line]

theorem normalized (k : I) (x : I → ℤ) :
    approxProd {Rat.infinitePlace} {Rat.finitePlace two,Rat.finitePlace three}
      (fun v ↦ v) (forms k) (line x) =
      volume k x / (size x * (floorSize two x * floorSize three x))^Fintype.card I := by
  have hinf : ∀ i, (Rat.infinitePlace.1)
      (forms k Rat.infinitePlace.1 i (line x)) = |(x i : ℝ)| := by
    intro i
    rw [forms,ite_eq_right sepInf,LinearMap.proj_apply,
      ← NumberField.InfinitePlace.coe_apply,Rat.infinitePlace_apply]
    simp [line]
  have h₂ : ∀ i, (Rat.finitePlace two).1
      (forms k (Rat.finitePlace two).1 i (line x)) = localSize two (x i) := by
    intro i
    rw [forms,ite_eq_right sep23,LinearMap.proj_apply]
    rfl
  have h₃ : ∀ i, (Rat.finitePlace three).1
      (forms k (Rat.finitePlace three).1 i (line x)) = localSize three (diff k x i) :=
    fun i ↦ by rw [eval₃]; rfl
  have hsup : (⨆ i, Rat.infinitePlace (line x i)) = size x := by
    simp only [line,size,Rat.infinitePlace_apply,Rat.cast_abs,Rat.cast_intCast]
  have hne : Rat.finitePlace two ≠ Rat.finitePlace three :=
    fun h ↦ sep23 (congrArg Subtype.val h)
  have e : (fun i ↦ algebraMap ℚ ℚ (line x i)) = line x := by ext i; simp
  rw [approxProd,prod_singleton,prod_pair hne,
    NumberField.InfinitePlace.IsReal.mult_eq_one Rat.isReal_infinitePlace,pow_one]
  simp only [e,hinf,h₂,h₃,hsup,prod_div_distrib,prod_const,card_univ,
    div_mul_div_comm,mul_pow,volume]
  rfl

theorem integral_subspace [Nontrivial I] (k : I) {ε : ℝ} (hε : 0 < ε) :
    ∃ T : Finset (Submodule ℚ (I → ℚ)), (∀ V ∈ T, V ≠ ⊤) ∧
    ∀ x : I → ℤ, line x ≠ 0 → volume k x ≤ size x ^ (-ε) → ∃ V ∈ T, line x ∈ V := by
  obtain ⟨T,hT,hcov⟩ := NumberField.exists_finset_submodule_of_approxProd_le
    {Rat.infinitePlace} {Rat.finitePlace two,Rat.finitePlace three} (forms k)
    (fun _ _ ↦ forms_independent _ _) (fun _ _ ↦ forms_independent _ _) hε
  refine ⟨T,hT,?_⟩
  intro x hx hvol
  apply hcov _ hx
  let H := mulHeight (line x)
  have hp : 0 < H := mulHeight_pos _
  have hl : H ≤ size x := height_le x hx
  have hf : H ≤ size x * (floorSize two x * floorSize three x) := by
    have h := height_bound x hx {Rat.finitePlace two,Rat.finitePlace three}
    have hne : Rat.finitePlace two ≠ Rat.finitePlace three :=
      fun h ↦ sep23 (congrArg Subtype.val h)
    rw [prod_pair hne] at h
    exact h
  have hn := hvol.trans (Real.rpow_le_rpow_of_nonpos hp hl (by linarith : -ε ≤ 0))
  rw [normalized,show -(Fintype.card I : ℝ) - ε = -ε - Fintype.card I by ring,
      Real.rpow_sub hp,Real.rpow_natCast]
  exact div_le_div₀ (Real.rpow_nonneg hp.le _) hn (pow_pos hp _) (pow_le_pow_left₀ hp.le hf _)

end Arithmetic
end PowerChanges

/-! The product estimate at the three places, and its comparison with height. -/
open Finset
namespace PowerChanges
open Arithmetic

theorem local_nonneg (p : Nat.Primes) (z : ℤ) : 0 ≤ localSize p z :=
  AbsoluteValue.nonneg _ _

theorem local_bound (p : Nat.Primes) (z : ℤ) {a : ℕ}
    (h : ((p.val : ℤ)^a) ∣ z) :
    localSize p z * (p.val : ℝ)^a ≤ 1 := by
  have hb := (padicNorm.dvd_iff_norm_le (p := p.val) (n := a) (z := z)).mp
    (by simpa only [Nat.cast_pow] using h)
  rw [zpow_neg,zpow_natCast] at hb
  have hp : (0:ℚ) < p.val := by exact_mod_cast p.2.pos
  rw [← one_div] at hb
  have he := (le_div_iff₀ (pow_pos hp a)).mp hb
  unfold localSize
  rw [Rat.finitePlace_apply]
  exact_mod_cast he

theorem local_three {z : ℤ} {a : ℕ} (h : (3:ℤ)^a ∣ z) :
    localSize three z * 3^a ≤ 1 := by
  simpa [three] using local_bound three z (a := a) (by simpa [three] using h)

theorem local_two {z : ℤ} {a : ℕ} (h : (2:ℤ)^a ∣ z) :
    localSize two z * 2^a ≤ 1 := by
  simpa [two] using local_bound two z (a := a) (by simpa [two] using h)

namespace Small
variable {I : Type} [Fintype I] {h J W : ℕ} (P : Small I h J W)

omit [Fintype I] in
theorem factor (k i : I) :
    |(P.Z i : ℝ)| * (localSize two (P.Z i) * localSize three (diff k P.Z i)) *
      2^(P.w i) * (if i = k then 2^J else 1) ≤ if i = k then 3^h else 1 := by
  let U := |(P.Z i : ℝ)| * (localSize two (P.Z i) * localSize three (diff k P.Z i))
  have hp := local_nonneg two (P.Z i)
  have hq := local_nonneg three (diff k P.Z i)
  have ht : |(P.Z i : ℝ)| * 2^(J+P.w i) ≤ (2:ℝ)^(P.b i) * 3^h := by
    exact_mod_cast P.tiny i
  have hu : (U * 2^(P.w i)) * 2^J ≤ localSize three (diff k P.Z i) * 3^h := by
    calc
      _ = (|(P.Z i : ℝ)| * 2^(J+P.w i)) * localSize two (P.Z i) *
          localSize three (diff k P.Z i) := by unfold U; rw [pow_add]; ring
      _ ≤ (2^(P.b i) * 3^h) * localSize two (P.Z i) *
          localSize three (diff k P.Z i) :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right ht hp) hq
      _ = localSize three (diff k P.Z i) * 3^h * (localSize two (P.Z i) * 2^(P.b i)) :=
        by ring
      _ ≤ _ := mul_le_of_le_one_right (by positivity) (local_two (P.val i))
  change U * _ * _ ≤ _
  by_cases he : i = k
  · rw [ite_eq_left he,ite_eq_left he]
    exact hu.trans (mul_le_of_le_one_left (by positivity)
      (by simpa using local_three (z := diff k P.Z i) (a := 0) (by simp)))
  · rw [ite_eq_right he,ite_eq_right he,mul_one]
    have hd : (3:ℤ)^h ∣ diff k P.Z i := by simpa [diff,he] using P.kong i k
    exact (le_mul_of_one_le_right (show 0 ≤ U*2^(P.w i) from by unfold U; positivity)
      (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2) (n := J))).trans
      (hu.trans (local_three hd))

theorem volume_le (k : I) :
    volume k P.Z * 2^(∑ i, P.w i) * 2^J ≤ 3^h := by
  have hnn (i : I) (_ : i ∈ (univ : Finset I)) :
      0 ≤ |(P.Z i : ℝ)| * (localSize two (P.Z i) * localSize three (diff k P.Z i)) *
        2^(P.w i) * (if i = k then 2^J else 1) := by
    have := local_nonneg two (P.Z i)
    have := local_nonneg three (diff k P.Z i)
    split_ifs <;> positivity
  have hg := Finset.prod_le_prod₀ hnn (fun i _ ↦ P.factor k i)
  simpa only [volume,prod_mul_distrib,prod_ite_eq',mem_univ,ite_true,
    prod_pow_eq_pow_sum] using hg

omit [Fintype I] in
theorem size_le {A : ℕ} (hh : h ≤ A*J) (hw : W ≤ 8*(A*J)) :
    Arithmetic.size P.Z ≤ ((2:ℝ)^J)^(10*A+1) := by
  apply Real.iSup_le _ (by positivity)
  intro i
  have h1 := (P.bound i).trans hw
  have he : P.b i + 2*h ≤ J*(10*A+1) := by
    rw [Nat.mul_add,Nat.mul_one,← Nat.mul_assoc, Nat.mul_comm J 10, Nat.mul_assoc,
      Nat.mul_comm J A]
    omega
  have h2 : (3:ℝ)^h ≤ 2^(2*h) := by
    rw [pow_mul]
    exact pow_le_pow_left₀ (by norm_num) (by norm_num) _
  calc
    _ ≤ (2:ℝ)^(P.b i) * 3^h := by exact_mod_cast P.size i
    _ ≤ 2^(P.b i)*2^(2*h) := mul_le_mul_of_nonneg_left h2 (by positivity)
    _ ≤ _ := by rw [← pow_add,← pow_mul]; exact pow_le_pow_right₀ (by norm_num) he

omit [Fintype I] in
theorem line_ne_zero (k : I) : line P.Z ≠ 0 := by
  intro h
  have he : (P.Z k : ℚ) = 0 := congrFun h k
  exact P.nz k (by exact_mod_cast he)

theorem criterion {A : ℕ} (hh : h ≤ A*J) (hw : W ≤ 8*(A*J)) (k : I)
    (hm : 2*h < ∑ i, P.w i) :
    volume k P.Z ≤ Arithmetic.size P.Z ^ (-((10*A+1 : ℕ):ℝ)⁻¹) := by
  have hy : 0 < Arithmetic.size P.Z := by
    exact lt_of_lt_of_le (Height.mulHeight_pos _) (height_le _ (P.line_ne_zero k))
  apply le_trans _ (Real.rpow_le_rpow_of_nonpos hy (P.size_le hh hw)
    (by simp; positivity))
  have he : (((2:ℝ)^J)^(10*A+1)) ^ (-((10*A+1 : ℕ):ℝ)⁻¹) = ((2:ℝ)^J)⁻¹ := by
    rw [← Real.rpow_natCast,← Real.rpow_mul (by positivity),mul_neg,
      mul_inv_cancel₀ (by positivity),Real.rpow_neg_one]
  rw [he,← one_div,le_div_iff₀ (by positivity)]
  apply le_of_mul_le_mul_right _ (by positivity : (0:ℝ) < 2^(∑ i, P.w i))
  rw [one_mul,mul_right_comm]
  apply le_trans (P.volume_le k)
  have hn : (3:ℝ)^h ≤ 2^(2*h) := by
    rw [pow_mul]
    exact pow_le_pow_left₀ (by norm_num) (by norm_num) _
  exact hn.trans (pow_le_pow_right₀ (by norm_num) hm.le)

end Small
end PowerChanges

/-! A fixed hyperplane cannot hold the separated coordinates at large scales.
This makes the arithmetic budget uniform over all bounded dimensions. -/
namespace PowerChanges
open Arithmetic

namespace Small
variable {I : Type} [Fintype I]

theorem no_relation {h J W : ℕ} (P : Small I h J W) (c : I → ℚ)
    (hn : ∃ i, c i ≠ 0)
    (hgap : ∀ j, c j ≠ 0 → ∑ i, |c i| < (2^J-1)*|c j|) :
    ∑ i, line P.Z i * c i ≠ 0 := by
  let s := univ.filter fun i ↦ c i ≠ 0
  have hs : s.Nonempty := by
    obtain ⟨i,hi⟩ := hn
    exact ⟨i,mem_filter.mpr ⟨mem_univ _,hi⟩⟩
  obtain ⟨j,hj,hm⟩ := s.exists_max_image P.b hs
  let x := line P.Z
  have hx : 0 < |x j| := abs_pos.mpr (by unfold x line; exact_mod_cast P.nz j)
  have hG : (0:ℚ) ≤ 2^J-1 := sub_nonneg.mpr (one_le_pow₀ (by norm_num))
  have hc := hgap j (mem_filter.mp hj).2
  have he : ∀ i ∈ univ.erase j, (2^J-1)*|x i*c i| ≤ |x j| * |c i| := by
    intro i hi
    by_cases hn : c i = 0
    · simp [hn]
    have hg : (2:ℚ)^J * |x i| ≤ |x i| + |x j| := by
      unfold x line
      exact_mod_cast P.gap (ne_of_mem_erase hi) (hm i (mem_filter.mpr ⟨mem_univ _,hn⟩))
    rw [abs_mul,← mul_assoc]
    exact mul_le_mul_of_nonneg_right (by linarith) (abs_nonneg _)
  have hsum : (2^J-1)*|∑ i ∈ univ.erase j, x i*c i| <
      (2^J-1)*|x j*c j| := by
    calc
      _ ≤ (2^J-1)*∑ i ∈ univ.erase j, |x i*c i| :=
        mul_le_mul_of_nonneg_left (abs_sum_le_sum_abs _ _) hG
      _ ≤ |x j| * ∑ i ∈ univ.erase j, |c i| := by
        rw [mul_sum,mul_sum]
        exact sum_le_sum he
      _ ≤ |x j| * ∑ i, |c i| := by
        apply mul_le_mul_of_nonneg_left _ hx.le
        exact sum_le_sum_of_subset_of_nonneg (erase_subset _ _) (fun i _ _ ↦ abs_nonneg _)
      _ < |x j| * ((2^J-1)*|c j|) := mul_lt_mul_of_pos_left hc hx
      _ = _ := by rw [abs_mul]; ring
  intro eq
  have e : ∑ i ∈ univ.erase j, x i*c i = -(x j*c j) :=
    eq_neg_of_add_eq_zero_left ((univ.sum_erase_add (fun i ↦ x i*c i) (mem_univ j)).trans eq)
  rw [e,abs_neg] at hsum
  exact lt_irrefl _ hsum

theorem outside (V : Submodule ℚ (I → ℚ)) (hv : V ≠ ⊤) :
    ∃ M : ℕ, ∀ J ≥ M, ∀ h W : ℕ, ∀ P : Small I h J W, line P.Z ∉ V := by
  obtain ⟨f,hf,hm⟩ := Submodule.exists_dual_map_eq_bot_of_lt_top
    (lt_top_iff_ne_top.mpr hv) inferInstance
  let c : I → ℚ := fun i ↦ f (fun j ↦ if i = j then 1 else 0)
  have he (x : I → ℚ) : f x = ∑ i, x i * c i := by
    rw [LinearMap.pi_apply_eq_sum_univ f x]
    exact sum_congr rfl fun i _ ↦ by rw [smul_eq_mul]
  have hn : ∃ i, c i ≠ 0 := by
    by_contra! h
    exact hf (LinearMap.ext fun x ↦ by simp [he x,h])
  have hbig (i : I) : ∃ N : ℕ, ∀ J ≥ N, c i ≠ 0 →
      ∑ r, |c r| < (2^J-1)*|c i| := by
    obtain ⟨N,hN⟩ := pow_unbounded_of_one_lt ((∑ r, |c r|) / |c i| + 1)
      (by norm_num : (1:ℚ) < 2)
    refine ⟨N,fun J hJ hi ↦ ?_⟩
    rw [← div_lt_iff₀ (abs_pos.mpr hi)]
    exact (lt_sub_iff_add_lt).mpr (lt_of_lt_of_le hN (pow_le_pow_right₀ (by norm_num) hJ))
  choose N hN using hbig
  obtain ⟨M,hM⟩ := (univ.image N).exists_le
  refine ⟨M,?_⟩
  intro J hJ h W P hmem
  have hzero := Submodule.mem_map_of_mem (f := f) hmem
  rw [hm,Submodule.mem_bot,he] at hzero
  exact P.no_relation c hn (fun j ↦ hN j J ((hM _ (mem_image_of_mem _ (mem_univ j))).trans hJ))
    hzero

theorem in_dimension (I : Type) [Fintype I] (A : ℕ) :
    ∃ M : ℕ, ∀ J ≥ M, ∀ h ≤ A*J, ∀ P : Small I h J (8*(A*J)),
      ∑ i, P.w i ≤ 2*h := by
  by_cases ht : Nontrivial I
  · let k := Classical.choice (inferInstance : Nonempty I)
    obtain ⟨T,hT,hcov⟩ := integral_subspace k
      (show (0:ℝ) < ((10*A+1:ℕ):ℝ)⁻¹ by positivity)
    have uniform (V : Submodule ℚ (I → ℚ)) :
        ∃ M : ℕ, V ∈ T → ∀ J ≥ M, ∀ h W : ℕ, ∀ P : Small I h J W, line P.Z ∉ V := by
      by_cases hv : V ∈ T
      · obtain ⟨M,hM⟩ := outside V (hT V hv)
        exact ⟨M,fun _ ↦ hM⟩
      · exact ⟨0,fun h ↦ False.elim (hv h)⟩
    choose N hN using uniform
    obtain ⟨M,hM⟩ := (T.image N).exists_le
    refine ⟨M,?_⟩
    intro J hJ h hh P
    by_contra! hs
    obtain ⟨V,hv,hmem⟩ := hcov _ (P.line_ne_zero k) (P.criterion hh le_rfl k hs)
    exact hN V hv J ((hM _ (mem_image_of_mem _ hv)).trans hJ) h _ P hmem
  · have : Subsingleton I := not_nontrivial_iff_subsingleton.mp ht
    refine ⟨0,?_⟩
    intro J _ h _ P
    cases isEmpty_or_nonempty I with
    | inl he => simp
    | inr he =>
      let : Unique I := ⟨⟨Classical.choice he⟩,fun i ↦ Subsingleton.elim i _⟩
      rw [Fintype.sum_unique]
      exact P.single _

def pull {I' : Type} {h J W : ℕ} (P : Small I h J W) (e : I' ≃ I) : Small I' h J W :=
  { Z := P.Z ∘ e
    b := P.b ∘ e
    w := P.w ∘ e
    bound := fun i ↦ P.bound (e i)
    nz := fun i ↦ P.nz (e i)
    distinct := P.distinct.comp e.injective
    val := fun i ↦ P.val (e i)
    kong := fun i j ↦ P.kong (e i) (e j)
    tiny := fun i ↦ P.tiny (e i) }

theorem budget : Budget := by
  intro A
  choose N hN using fun n : ℕ ↦ in_dimension (Fin n) A
  obtain ⟨M,hM⟩ := ((range (8*A+1)).image N).exists_le
  refine ⟨M,?_⟩
  intro J hJ h hh I inst hc P
  have hn := hM _ (mem_image_of_mem _ (mem_range.mpr (Nat.lt_succ_of_le hc)))
  let e := (Fintype.equivFin I).symm
  have he := hN _ J (hn.trans hJ) h hh (P.pull e)
  exact (Equiv.sum_comp e P.w).ge.trans he

end Small
end PowerChanges

namespace PowerChanges

/-- Every fixed positive loss is allowed in the power of the window size.
The lower constant is uniform in the starting odd multiplier. -/
theorem dense {η : ℝ} (hη : 0 < η) : ∃ c : ℝ, 0 < c ∧
    ∀ d m K : ℕ, Odd d → 0 < m → 0 < K →
    c*m*((min m K : ℕ):ℝ)^(1-η) ≤ (∑ t ∈ range m, changes K (3^t*d) : ℕ) := by
  obtain ⟨C,hC,hs⟩ := score Small.budget hη
  refine ⟨C⁻¹,inv_pos.mpr hC,?_⟩
  intro d m K hd hm hK
  let N := min m K
  have hN : 0 < (N:ℝ) := by exact_mod_cast lt_min hm hK
  rw [Real.rpow_sub hN,Real.rpow_one,← mul_div_assoc]
  apply (div_le_iff₀ (by positivity)).mpr
  rw [mul_assoc,inv_mul_le_iff₀ hC,← mul_assoc]
  exact hs d m K hd hm hK

/-- Across the ordinary binary expansions of any m consecutive powers of
three, padded by one zero at each end, the number of changes is almost
quadratic. The same lower bound with half the constant applies to ones. -/
theorem powers {η : ℝ} (hη : 0 < η) : ∃ c : ℝ, 0 < c ∧
    ∀ b m : ℕ, 0 < m →
      c*(m:ℝ)^(2-η) ≤ (∑ t ∈ range m, fullChanges (3^(t+b)) : ℕ) ∧
      c*(m:ℝ)^(2-η) ≤ 2*(∑ t ∈ range m, ones (3^(t+b)) : ℕ) := by
  obtain ⟨c,hc,hd⟩ := dense hη
  refine ⟨c,hc,?_⟩
  intro b m hm
  have h1 := hd (3^b) m m ((by decide : Odd (3:ℕ)).pow) hm hm
  rw [min_self] at h1
  have hp : 0 < (m:ℝ) := by exact_mod_cast hm
  have h2 : c*(m:ℝ)^(2-η) ≤ (∑ t ∈ range m, fullChanges (3^(t+b)) : ℕ) := by
    rw [show (2:ℝ)-η = 1+(1-η) by ring,Real.rpow_add hp,Real.rpow_one,← mul_assoc]
    refine h1.trans ?_
    have htr := sum_le_sum (s := range m) (fun t _ ↦ trunc ((3:ℕ)^t*3^b) m)
    simp only [← pow_add] at htr ⊢
    exact_mod_cast htr
  refine ⟨h2,h2.trans ?_⟩
  have h3 := sum_le_sum (s := range m) (fun t _ ↦ change_ones (3^(t+b)))
  rw [← mul_sum] at h3
  exact_mod_cast h3

#print axioms PowerChanges.dense
#print axioms PowerChanges.powers

end PowerChanges
#print axioms PowerChanges.Small.budget
