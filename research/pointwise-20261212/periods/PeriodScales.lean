import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
A single fixed nonzero linear equation can account for few dyadic scales.
Take I to be its nonzero coefficient indices, c their binary valuations,
and v n i the valuations of the coordinates at scale 2^n. The signed u n i
include the odd parts of both the coordinates and the coefficients.
No Subspace Theorem input is used in this finite lemma.
-/

namespace PeriodScales
open Finset
variable {ι : Type*} [DecidableEq ι]

lemma tied (I : Finset ι) (hI : I.Nonempty) (a : ι → ℕ) (u : ι → ℤ)
    (hu : ∀ i ∈ I, ¬ (2:ℤ) ∣ u i)
    (hz : ∑ i ∈ I, (2:ℤ)^(a i)*u i = 0) :
    ∃ i ∈ I, ∃ j ∈ I, i≠j ∧ a i = a j := by
  obtain ⟨i,hi,hmin⟩ := I.exists_min_image a hI
  by_contra! hf
  have hd : (2:ℤ)^(a i+1) ∣ ∑ j ∈ I.erase i, (2:ℤ)^(a j)*u j := by
    refine dvd_sum fun j hj => ?_
    obtain ⟨hne,hj⟩ := mem_erase.mp hj
    have hlt := (hmin j hj).lt_of_ne (hf i hi j hj (Ne.symm hne))
    exact (pow_dvd_pow _ hlt).trans (dvd_mul_right _ _)
  rw [sum_erase_eq_sub hi,hz,zero_sub,dvd_neg,pow_succ] at hd
  exact hu i hi ((Int.mul_dvd_mul_iff_left (by positivity : (2:ℤ)^(a i)≠0)).mp hd)

lemma pair (I : Finset ι) (hI : I.Nonempty) (c v : ι → ℕ)
    (u : ι → ℤ) (K n : ℕ)
    (hu : ∀ i ∈ I, ¬ (2:ℤ) ∣ u i)
    (hv : ∀ i ∈ I, v i ≤ 5*2^n)
    (sep : ∀ i ∈ I, ∀ j ∈ I, v i ≤ v j → i ≠ j →
      2^n ≤ 2*K*(v j-v i))
    (hz : ∑ i ∈ I, (2:ℤ)^(c i+v i)*u i = 0) :
    ∃ i ∈ I, ∃ j ∈ I, 2^n ≤ 2*K*(c i-c j) ∧ c i-c j ≤ 5*2^n := by
  obtain ⟨i,hi,j,hj,hne,ht⟩ := tied I hI (fun i => c i+v i) u hu hz
  change c i+v i=c j+v j at ht
  rcases le_total (v i) (v j) with h|h
  · have hb := sep i hi j hj h hne
    rw [show v j-v i=c i-c j by omega] at hb
    have := hv j hj
    exact ⟨i,hi,j,hj,hb,by omega⟩
  · have hb := sep j hj i hi h (Ne.symm hne)
    rw [show v i-v j=c j-c i by omega] at hb
    have := hv i hi
    exact ⟨j,hj,i,hi,hb,by omega⟩

lemma bound (m n H K d : ℕ) (h : 10*K < 2^H)
    (hl : 2^m ≤ 2*K*d) (hu : d ≤ 5*2^n) : m < n+H := by
  apply (Nat.pow_lt_pow_iff_right (by decide : 1<2)).mp
  rw [pow_add]
  calc
    _ ≤ 2*K*(5*2^n) := hl.trans (Nat.mul_le_mul_left _ hu)
    _ = 2^n*(10*K) := by ring
    _ < _ := Nat.mul_lt_mul_of_pos_left h (by positivity)

lemma close (m n H : ℕ) (hm : m<n+H) (hn : n<m+H) (hr : m%H=n%H) :
    m=n := by
  wlog h : m≤n generalizing m n
  · exact (this n m hn hm hr.symm (by omega)).symm
  have hd := (Nat.modEq_iff_dvd' h).mp (show m ≡ n [MOD H] from hr)
  by_contra hne
  have hp := Nat.le_of_dvd (by omega : 0<n-m) hd
  omega

theorem one_equation (I : Finset ι) (hI : I.Nonempty) (c : ι → ℕ)
    (v : ℕ → ι → ℕ) (u : ℕ → ι → ℤ) (K H : ℕ) (S : Finset ℕ)
    (h : 10*K<2^H) (hH : 0<H)
    (hu : ∀ n ∈ S, ∀ i ∈ I, ¬ (2:ℤ) ∣ u n i)
    (hv : ∀ n ∈ S, ∀ i ∈ I, v n i ≤ 5*2^n)
    (sep : ∀ n ∈ S, ∀ i ∈ I, ∀ j ∈ I, v n i ≤ v n j → i ≠ j →
      2^n ≤ 2*K*(v n j-v n i))
    (hz : ∀ n ∈ S, ∑ i ∈ I, (2:ℤ)^(c i+v n i)*u n i = 0) :
    S.card ≤ I.card * (I.card * H) := by
  classical
  have hb (n : ℕ) (hn : n∈S) : ∃ ij ∈ I ×ˢ I,
      2^n ≤ 2*K*(c ij.1-c ij.2) ∧ c ij.1-c ij.2 ≤ 5*2^n := by
    obtain ⟨i,hi,j,hj,h1,h2⟩ := pair I hI c (v n) (u n) K n (hu n hn) (hv n hn)
      (sep n hn) (hz n hn)
    exact ⟨(i,j),mem_product.mpr ⟨hi,hj⟩,h1,h2⟩
  obtain ⟨i,hi⟩ := hI
  let : Nonempty ι := ⟨i⟩
  choose! f hf hf' using hb
  let g := fun n => (f n,n%H)
  have hmaps : Set.MapsTo g ↑S ↑((I ×ˢ I) ×ˢ range H) := by
    intro n hn
    exact mem_product.mpr ⟨hf n hn,mem_range.mpr (Nat.mod_lt n hH)⟩
  have hinj : Set.InjOn g ↑S := by
    intro m hm n hn he
    have h1 : f m=f n := congrArg Prod.fst he
    have h2 : m%H=n%H := congrArg Prod.snd he
    have h3 := hf' m hm
    rw [h1] at h3
    exact close m n H (bound m n H K _ h h3.1 (hf' n hn).2)
      (bound n m H K _ h (hf' n hn).1 h3.2) h2
  simpa [card_product,mul_assoc] using card_le_card_of_injOn g hmaps hinj

end PeriodScales
#print axioms PeriodScales.one_equation
