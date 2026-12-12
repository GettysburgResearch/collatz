import Mathlib.Data.Finset.Max
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Arithmetic for MACRO.md. A launch records the signed displacement from a
binary center at the first appearance, at a strictly positive time. The
Subspace Theorem and the subsequent selection of a basis are external.
-/

namespace Runs

structure Launch (H d : ℕ) where
  t : ℕ
  v : ℕ
  k : ℕ
  l : ℕ
  s : ℤ
  time : 0 < t
  top : t ≤ H
  unit : ¬3 ∣ k
  small : s.natAbs*2^l ≤ 2^v
  eq : (3:ℤ)^t*d = k*2^v+s

namespace Launch

variable {H d : ℕ} (B : Launch H d)

def Z : ℤ := (3:ℤ)^(H-B.t)*B.s

theorem nonzero : ¬ (3:ℤ) ∣ B.s ∧ B.Z ≠ 0 := by
  have ns : ¬(3:ℤ) ∣ B.s := by
    intro hs
    have h1 : (3:ℤ) ∣ (3:ℤ)^B.t*d :=
      dvd_mul_of_dvd_left (dvd_pow_self _ (Nat.ne_of_gt B.time)) _
    rw [B.eq] at h1
    have h2 : (3:ℤ) ∣ (B.k:ℤ)*2^B.v := by simpa using dvd_sub h1 hs
    have h3 : 3 ∣ B.k*2^B.v := by exact_mod_cast h2
    exact Nat.prime_three.not_dvd_mul B.unit
      (fun e => (by decide : ¬3 ∣ 2) (Nat.prime_three.dvd_of_dvd_pow e)) h3
  refine ⟨ns,mul_ne_zero (pow_ne_zero _ (by decide)) ?_⟩
  exact fun h => ns (h ▸ dvd_zero _)

theorem common : B.Z + (3:ℤ)^(H-B.t)*(B.k*2^B.v) = (3:ℤ)^H*d := by
  unfold Z
  rw [← mul_add, add_comm B.s, ← B.eq, ← mul_assoc, ← pow_add, Nat.sub_add_cancel B.top]

theorem distinct (C : Launch H d)
    (hd : B.t ≠ C.t ∨ (B.v < C.v ∧ B.k % 2 = 1)) : B.Z ≠ C.Z := by
  intro h
  have aux (B C : Launch H d) (ht : B.t < C.t) (he : B.Z = C.Z) : False := by
    have hs : H-B.t = (H-C.t)+(C.t-B.t) := by
      have := C.top
      omega
    unfold Z at he
    rw [hs, pow_add, mul_assoc] at he
    have he' := mul_left_cancel₀ (pow_ne_zero (H-C.t) (by decide : (3:ℤ) ≠ 0)) he
    apply C.nonzero.1
    rw [← he']
    exact dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _
  rcases lt_trichotomy B.t C.t with ht | ht | ht
  · exact aux B C ht h
  · obtain ⟨hv,hk⟩ := hd.resolve_left (not_not.mpr ht)
    have e := B.common.trans C.common.symm
    rw [h, ht, add_right_inj] at e
    have e' := mul_left_cancel₀ (pow_ne_zero (H-C.t) (by decide : (3:ℤ) ≠ 0)) e
    have hs : C.v = (C.v-B.v)+B.v := (Nat.sub_add_cancel hv.le).symm
    rw [hs, pow_add, ← mul_assoc] at e'
    have eq := mul_right_cancel₀ (pow_ne_zero B.v (by decide : (2:ℤ) ≠ 0)) e'
    have he : (2:ℤ) ∣ B.k := by
      rw [eq]
      exact dvd_mul_of_dvd_right (dvd_pow_self _ (by omega)) _
    omega
  · exact aux C B ht h.symm

theorem separated (C : Launch H d) (hv : B.v ≤ C.v) (hd : B.Z ≠ C.Z) :
    (3:ℕ)^(H-max B.t C.t)*2^B.v ≤ B.Z.natAbs+C.Z.natAbs := by
  let r := H-max B.t C.t
  let w : ℤ := (3:ℤ)^(H-C.t-r)*C.k*2^(C.v-B.v) - 3^(H-B.t-r)*B.k
  have eB : (3:ℤ)^r*3^(H-B.t-r) = 3^(H-B.t) := by
    rw [← pow_add, Nat.add_sub_of_le (by unfold r; omega)]
  have eC : (3:ℤ)^r*3^(H-C.t-r) = 3^(H-C.t) := by
    rw [← pow_add, Nat.add_sub_of_le (by unfold r; omega)]
  have ev : (2:ℤ)^B.v*2^(C.v-B.v) = 2^C.v := by
    rw [← pow_add, Nat.add_sub_of_le hv]
  have hEq : B.Z-C.Z = (3:ℤ)^r*2^B.v*w := by
    unfold w
    linear_combination B.common - C.common +
      ((B.k:ℤ)*2^B.v)*eB - ((C.k:ℤ)*2^B.v*2^(C.v-B.v))*eC -
      ((3:ℤ)^(H-C.t)*C.k)*ev
  have hw : w ≠ 0 := by
    intro h
    rw [h,mul_zero] at hEq
    exact hd (sub_eq_zero.mp hEq)
  have h := Int.natAbs_sub_le B.Z C.Z
  rw [hEq, Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_pow] at h
  change (3:ℕ)^r*2^B.v*w.natAbs ≤ _ at h
  apply le_trans _ h
  change 3^r*2^B.v ≤ _
  simpa using Nat.mul_le_mul_left (3^r*2^B.v) (Int.natAbs_pos.mpr hw : 1 ≤ w.natAbs)

theorem ratio (C : Launch H d) (hv : B.v ≤ C.v) (hd : B.Z ≠ C.Z) :
    2^B.l*B.Z.natAbs ≤ 3^(C.t-B.t)*(B.Z.natAbs+C.Z.natAbs) := by
  apply le_trans _ (Nat.mul_le_mul_left _ (B.separated C hv hd))
  have hs : H-B.t = (C.t-B.t)+(H-max B.t C.t) := by
    have := B.top
    have := C.top
    omega
  rw [Z]
  rw [Int.natAbs_mul, Int.natAbs_pow, hs, pow_add]
  change 2^B.l*((3^(C.t-B.t)*3^(H-max B.t C.t))*B.s.natAbs) ≤ _
  linarith [Nat.mul_le_mul_left (3^(C.t-B.t)*3^(H-max B.t C.t)) B.small]

private theorem abs_sum_nat {ι : Type*} (s : Finset ι) (f : ι → ℤ) :
    (∑ i ∈ s, f i).natAbs ≤ ∑ i ∈ s, (f i).natAbs := by
  have h : ((∑ i ∈ s, f i).natAbs : ℤ) ≤ ((∑ i ∈ s, (f i).natAbs : ℕ) : ℤ) := by
    rw [Int.natCast_natAbs, Nat.cast_sum]
    simp only [Int.natCast_natAbs]
    exact Finset.abs_sum_le_sum_abs _ _
  exact_mod_cast h

/-- Exclusion of all integral hyperplanes of a given coefficient size.
Restrict to the nonzero coefficients of the proposed relation. -/
theorem close_excludes {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (B : ι → Launch H d) (c : ι → ℤ)
    (hd : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → (B i).Z ≠ (B j).Z)
    (hc : ∀ i ∈ s, c i ≠ 0)
    (hgap : ∀ i ∈ s, ∀ j ∈ s, (B i).v ≤ (B j).v →
        (2 + (∑ u ∈ s, (c u).natAbs))*3^((B j).t-(B i).t) ≤ 2^(B i).l) :
    (∑ i ∈ s, c i*(B i).Z) ≠ 0 := by
  classical
  obtain ⟨j,hj,hmax⟩ := s.exists_max_image (fun i => (B i).v) hs
  let M := 1 + ∑ i ∈ s, (c i).natAbs
  let f : ι → ℤ := fun i => c i*(B i).Z
  have hz : 0 < (B j).Z.natAbs := Int.natAbs_pos.mpr (B j).nonzero.2
  have hsum : (∑ i ∈ s.erase j, f i).natAbs < (B j).Z.natAbs := by
    apply Nat.lt_of_mul_lt_mul_left (a := M)
    calc
      _ ≤ M * ∑ i ∈ s.erase j, (f i).natAbs :=
        Nat.mul_le_mul_left M (abs_sum_nat _ _)
      _ ≤ (∑ i ∈ s.erase j, (c i).natAbs)*(B j).Z.natAbs := by
        rw [Finset.mul_sum, Finset.sum_mul]
        refine Finset.sum_le_sum ?_
        intro i hi
        have hi' := Finset.mem_of_mem_erase hi
        have hv := hmax i hi'
        have hh := hgap i hi' j hj hv
        have hsize : (M+1)*3^((B j).t-(B i).t) ≤ 2^(B i).l := by
          rw [show M+1 = 2 + (∑ u ∈ s, (c u).natAbs) by unfold M; omega]
          exact hh
        have hratio : M*(B i).Z.natAbs ≤ (B j).Z.natAbs := by
          have r := (Nat.mul_le_mul_right (B i).Z.natAbs hsize).trans
            ((B i).ratio (B j) hv (hd i hi' j hj (Finset.ne_of_mem_erase hi)))
          rw [mul_comm (M+1), mul_assoc] at r
          have h3 : 0 < 3^((B j).t-(B i).t) := pow_pos (by decide) _
          have r' := Nat.le_of_mul_le_mul_left r h3
          rw [add_mul, one_mul] at r'
          omega
        unfold f
        rw [Int.natAbs_mul, mul_left_comm]
        exact Nat.mul_le_mul_left _ hratio
      _ < M*(B j).Z.natAbs := by
        apply Nat.mul_lt_mul_of_pos_right _ hz
        exact lt_of_le_of_lt (Finset.sum_le_sum_of_subset (Finset.erase_subset _ _))
          (by unfold M; omega)
  have hj' : (B j).Z.natAbs ≤ (f j).natAbs := by
    unfold f
    rw [Int.natAbs_mul]
    simpa using Nat.mul_le_mul_right (B j).Z.natAbs (Int.natAbs_pos.mpr (hc j hj) :
      1 ≤ (c j).natAbs)
  intro h
  have eq : (∑ i ∈ s.erase j, f i) = -(f j) := eq_neg_of_add_eq_zero_left
    ((s.sum_erase_add f hj).trans h)
  rw [eq, Int.natAbs_neg] at hsum
  exact hsum.not_ge hj'


/-- Any strictly later time band with nonzero sum cannot be canceled by
terms earlier by at least k dates under the displayed size hypothesis. -/
theorem far_excludes {ι : Type*} (s p : Finset ι)
    (B : ι → Launch H d) (c : ι → ℤ) {V T k : ℕ}
    (late : ∀ i ∈ s, T ≤ (B i).t ∧ (B i).v ≤ V)
    (early : ∀ i ∈ p, (B i).t + k ≤ T)
    (threshold : T ≤ H)
    (hgap : (∑ i ∈ s, (c i).natAbs)*2^V < 3^k)
    (hn : (∑ i ∈ s, c i*(B i).Z) ≠ 0) :
    (∑ i ∈ s, c i*(B i).Z) + (∑ i ∈ p, c i*(B i).Z) ≠ 0 := by
  let f := fun i => c i*(B i).Z
  have he : (3:ℤ)^(k+(H-T)) ∣ ∑ i ∈ p, f i := by
    apply Finset.dvd_sum
    intro i hi
    have := early i hi
    exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_left (pow_dvd_pow _ (by omega)) _) _
  have hs : (∑ i ∈ s, f i).natAbs < 3^(k+(H-T)) := by
    calc
      _ ≤ ∑ i ∈ s, (f i).natAbs := abs_sum_nat _ _
      _ ≤ ((∑ i ∈ s, (c i).natAbs)*2^V)*3^(H-T) := by
        rw [Finset.sum_mul, Finset.sum_mul]
        apply Finset.sum_le_sum
        intro i hi
        obtain ⟨ht,hv⟩ := late i hi
        have ht' := Nat.pow_le_pow_right (n := 3) (by decide) (Nat.sub_le_sub_left ht H)
        have hv' := Nat.pow_le_pow_right (n := 2) (by decide) hv
        have h1 : 1 ≤ 2^(B i).l := Nat.one_le_pow _ _ (by decide)
        have h2 := Nat.mul_le_mul_left (B i).s.natAbs h1
        have h3 : (B i).s.natAbs ≤ 2^V := by
          have := (B i).small
          omega
        unfold f Z
        rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_pow, mul_assoc,
          mul_comm (2^V)]
        exact Nat.mul_le_mul_left _ (Nat.mul_le_mul ht' h3)
      _ < _ := by
        rw [pow_add]
        exact Nat.mul_lt_mul_of_pos_right hgap (pow_pos (by decide) _)
  intro h
  have hh : (3:ℤ)^(k+(H-T)) ∣ ∑ i ∈ s, f i := by
    rw [show (∑ i ∈ s, f i) = -(∑ i ∈ p, f i) from eq_neg_of_add_eq_zero_left h]
    exact dvd_neg.mpr he
  obtain ⟨w,hw⟩ := hh
  have hw' : w ≠ 0 := by
    intro h0
    rw [h0,mul_zero] at hw
    exact hn hw
  rw [hw,Int.natAbs_mul,Int.natAbs_pow] at hs
  have hp : 1 ≤ w.natAbs := Int.natAbs_pos.mpr hw'
  have := Nat.mul_le_mul_left (3^(k+(H-T))) hp
  change 3^(k+(H-T))*w.natAbs < 3^(k+(H-T)) at hs
  omega

end Launch
#print axioms Launch.nonzero
#print axioms Launch.common
#print axioms Launch.distinct
#print axioms Launch.separated
#print axioms Launch.ratio
#print axioms Launch.close_excludes
#print axioms Launch.far_excludes
end Runs
