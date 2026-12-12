import Mathlib.Data.Finset.Max
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Finite arithmetic for the simultaneous small-residue estimate in DENSE.md.
A row h steps before a birth has several long runs, clipped to one chunk.
Here G stores the common data and B the clipped run. The inequalities on
the two signed residues allow either bit at either boundary of the chunk.
The p-adic Subspace Theorem is a separate external input.
-/
namespace Runs

structure Grid where
  k : ℕ
  v : ℕ
  β : ℕ
  h : ℕ
  s : ℤ
  unit : ¬3 ∣ k
  back : 1 ≤ h

structure Block (G : Grid) where
  b : ℕ
  j : ℕ
  r : ℤ
  len : ℕ
  hb : G.β ≤ b
  hv : b ≤ G.v
  odd : j % 2 = 1
  small : 2*r.natAbs*2^len ≤ 2^b
  clip : 2*G.s.natAbs*2^len ≤ 2^b
  eq : (3:ℤ)^G.h*(j*2^b + r) = (G.k:ℤ)*2^G.v + G.s

namespace Block

variable {G : Grid} (B : Block G)

def Y : ℤ := G.k*2^(G.v-B.b) - (3:ℤ)^G.h*B.j

def Z : ℤ := (2:ℤ)^(B.b-G.β)*B.Y

theorem nonzero : B.Y ≠ 0 ∧ B.Z ≠ 0 := by
  have hn : B.Y ≠ 0 := by
    intro h
    unfold Y at h
    have eq : G.k*2^(G.v-B.b) = 3^G.h*B.j := by exact_mod_cast sub_eq_zero.mp h
    have h3 : 3 ∣ 3^G.h*B.j := dvd_mul_of_dvd_left (dvd_pow_self _ (by have := G.back; omega : G.h ≠ 0)) _
    rw [← eq] at h3
    exact Nat.prime_three.not_dvd_mul G.unit
      (fun e => (by decide : ¬3 ∣ 2) (Nat.prime_three.dvd_of_dvd_pow e)) h3
  exact ⟨hn, mul_ne_zero (pow_ne_zero _ (by decide)) hn⟩

private theorem center : B.Y*2^B.b = (3:ℤ)^G.h*B.r - G.s := by
  have e : (2:ℤ)^(G.v-B.b) * 2^B.b = 2^G.v := by
    rw [← pow_add, Nat.sub_add_cancel B.hv]
  unfold Y
  rw [sub_mul, mul_assoc, e]
  linarith [B.eq]

theorem size : B.Y.natAbs*2^B.len ≤ 3^G.h := by
  have h := Int.natAbs_sub_le ((3:ℤ)^G.h*B.r) G.s
  rw [← B.center, Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_mul, Int.natAbs_pow] at h
  change B.Y.natAbs*2^B.b ≤ 3^G.h*B.r.natAbs + G.s.natAbs at h
  have h3 : 1 ≤ 3^G.h := by exact Nat.one_le_pow _ _ (by decide)
  have h1 := Nat.mul_le_mul_right (2*2^B.len) h
  have h2 := Nat.mul_le_mul_left (3^G.h) B.small
  have h4 := Nat.mul_le_mul_left (2^B.b) h3
  apply Nat.le_of_mul_le_mul_left _ (show 0 < 2*2^B.b by positivity)
  linarith [B.clip]

theorem weight (hD : B.b-G.β ≤ D) (hA : G.h ≤ A) :
    B.Z.natAbs ≤ 2^D*3^A := by
  have h := B.size
  have h1 : B.Y.natAbs ≤ 3^G.h := by
    have h' : 1 ≤ 2^B.len := Nat.one_le_pow _ _ (by decide)
    have := Nat.mul_le_mul_left B.Y.natAbs h'
    omega
  unfold Z
  rw [Int.natAbs_mul, Int.natAbs_pow]
  exact Nat.mul_le_mul (Nat.pow_le_pow_right (by decide) hD)
    (h1.trans (Nat.pow_le_pow_right (by decide) hA))

theorem common : B.Z + (3:ℤ)^G.h*((2:ℤ)^(B.b-G.β)*B.j) =
    (G.k:ℤ)*2^(G.v-G.β) := by
  have e : (2:ℤ)^(B.b-G.β)*(2:ℤ)^(G.v-B.b) = 2^(G.v-G.β) := by
    rw [← pow_add, show B.b-G.β+(G.v-B.b) = G.v-G.β by
      have := B.hb
      have := B.hv
      omega]
  unfold Z Y
  linear_combination (norm := ring) (G.k : ℤ)*e

theorem separated (C : Block G) (hbc : B.b < C.b) :
    (3:ℤ)^G.h * 2^(B.b-G.β) ∣ B.Z-C.Z ∧
    (3:ℕ)^G.h*2^(B.b-G.β) ≤ B.Z.natAbs+C.Z.natAbs := by
  let w := (2:ℤ)^(C.b-B.b)*C.j-B.j
  have hw : w ≠ 0 := by
    have hodd : (B.j:ℤ) % 2 = 1 := by exact_mod_cast B.odd
    have hd : (2:ℤ) ∣ 2^(C.b-B.b)*C.j :=
      dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _
    unfold w
    omega
  have e : (2:ℤ)^(B.b-G.β)*2^(C.b-B.b) = 2^(C.b-G.β) := by
    rw [← pow_add, show B.b-G.β+(C.b-B.b) = C.b-G.β by
      have := B.hb
      omega]
  have hEq : B.Z-C.Z = (3:ℤ)^G.h*2^(B.b-G.β)*w := by
    unfold w
    linear_combination B.common - C.common - ((3:ℤ)^G.h*C.j)*e
  refine ⟨⟨w,hEq⟩,?_⟩
  have h := Int.natAbs_sub_le B.Z C.Z
  rw [hEq, Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_pow] at h
  change (3:ℕ)^G.h*2^(B.b-G.β)*w.natAbs ≤ _ at h
  apply le_trans _ h
  simpa using Nat.mul_le_mul_left (3^G.h*2^(B.b-G.β)) (Int.natAbs_pos.mpr hw :
    1 ≤ w.natAbs)

theorem ratio (C : Block G) (hbc : B.b < C.b) :
    2^B.len*B.Z.natAbs ≤ B.Z.natAbs+C.Z.natAbs := by
  apply le_trans _ (B.separated C hbc).2
  unfold Z
  rw [Int.natAbs_mul, Int.natAbs_pow]
  change 2^B.len*(2^(B.b-G.β)*B.Y.natAbs) ≤ _
  linarith [Nat.mul_le_mul_left (2^(B.b-G.β)) B.size]

theorem volume {ι : Type*} (s : Finset ι) (B : ι → Block G) :
    (∏ i ∈ s, (B i).Y.natAbs)*2^(∑ i ∈ s, (B i).len) ≤ (3^G.h)^s.card := by
  have h : (∏ i ∈ s, (B i).Y.natAbs*2^(B i).len) ≤ ∏ _i ∈ s, 3^G.h :=
    Finset.prod_le_prod (fun i _ => (B i).size)
  rw [Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, Finset.prod_const] at h
  exact h


private theorem abs_sum_nat {ι : Type*} (s : Finset ι) (f : ι → ℤ) :
    (∑ i ∈ s, f i).natAbs ≤ ∑ i ∈ s, (f i).natAbs := by
  have h : ((∑ i ∈ s, f i).natAbs : ℤ) ≤ ((∑ i ∈ s, (f i).natAbs : ℕ) : ℤ) := by
    rw [Int.natCast_natAbs, Nat.cast_sum]
    simp only [Int.natCast_natAbs]
    exact Finset.abs_sum_le_sum_abs _ _
  exact_mod_cast h

/-- Exclusion of all integral hyperplanes of a given coefficient size.
Restrict to the nonzero coefficients of the proposed relation. -/
theorem excludes {ι : Type*} (s : Finset ι) (hs : s.Nonempty)
    (B : ι → Block G) (c : ι → ℤ)
    (hd : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → (B i).b ≠ (B j).b)
    (hc : ∀ i ∈ s, c i ≠ 0)
    (hgap : ∀ i ∈ s, 2 + (∑ j ∈ s, (c j).natAbs) ≤ 2^(B i).len) :
    (∑ i ∈ s, c i*(B i).Z) ≠ 0 := by
  classical
  obtain ⟨j,hj,hmax⟩ := s.exists_max_image (fun i => (B i).b) hs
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
        have hlt := lt_of_le_of_ne (hmax i hi') (hd i hi' j hj (Finset.ne_of_mem_erase hi))
        have hsize : M+1 ≤ 2^(B i).len := by
          have := hgap i hi'
          unfold M
          omega
        have hratio : M*(B i).Z.natAbs ≤ (B j).Z.natAbs := by
          have r := (Nat.mul_le_mul_right (B i).Z.natAbs hsize).trans
            ((B i).ratio (B j) hlt)
          rw [add_mul, one_mul] at r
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

end Block
#print axioms Block.excludes
#print axioms Block.nonzero
#print axioms Block.size
#print axioms Block.weight
#print axioms Block.separated
#print axioms Block.ratio
#print axioms Block.volume
end Runs
