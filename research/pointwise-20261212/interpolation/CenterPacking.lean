import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-!
For multiplicative centers with coordinates 3^a 2^b and target forms
U + ξ V, where ξ = log 2 / log 3, vanishing on the centers gives
U a = 0, V b = 0 and V a + U b = 0. These three identities are inputs.

We prove a packing bound and a one-dimensional moment obstruction.
The interpretation via torus jets is in CENTER_PACKING.md.
-/

namespace Collatz.CenterPacking

abbrev Lattice (r : ℕ) := Fin r → ℤ

def InBox {r : ℕ} (J : ℕ) (a : Lattice r) : Prop :=
  ∀ k, -(J : ℤ) ≤ a k ∧ a k ≤ J

variable {r N J : ℕ} {G : Type*} [AddCommGroup G]

theorem box_sub {a b : Lattice r} (ha : InBox J a) (hb : InBox J b) :
    InBox (2 * J) (a - b) := by
  intro k
  rw [Pi.sub_apply]
  have := ha k
  have := hb k
  omega

/-- There are few distinct values of V(a), even when many centers
represent the same value. -/
theorem tags {T : Type*} [Fintype T] (U V : Lattice r →+ G) (a b : T → Lattice r)
    (ha : ∀ i, InBox J (a i)) (hb : ∀ i, InBox J (b i))
    (hU : ∀ i, U (a i) = 0) (hV : ∀ i, V (b i) = 0)
    (cross : ∀ i, V (a i) + U (b i) = 0)
    (dist : Function.Injective (fun i => V (a i))) :
    (Fintype.card T) ^ 2 ≤ (4 * J + 1) ^ r := by
  let f : T × T → Fin r → Fin (4 * J + 1) :=
    fun ij k => ⟨(a ij.1 k + b ij.2 k + 2 * J).toNat, by
      have := ha ij.1 k
      have := hb ij.2 k
      omega⟩
  have inj : Function.Injective f := by
    rintro ⟨i, j⟩ ⟨p, q⟩ e
    have sums : a i + b j = a p + b q := by
      funext k
      simp only [Pi.add_apply]
      have ek := Fin.mk.inj (congrFun e k)
      have := ha i k
      have := ha p k
      have := hb j k
      have := hb q k
      change (a i k + b j k + 2 * J).toNat = (a p k + b q k + 2 * J).toNat at ek
      omega
    have ei : V (a i) = V (a p) := by
      simpa only [map_add, hV, add_zero] using congrArg V sums
    have ej : U (b j) = U (b q) := by
      simpa only [map_add, hU, zero_add] using congrArg U sums
    refine Prod.ext (dist ei) (dist ?_)
    exact add_right_cancel ((congrArg (V (a j) + ·) ej.symm).trans
      ((cross j).trans (cross q).symm))
  have card := Fintype.card_le_of_injective f inj
  simpa only [Fintype.card_prod, Fintype.card_fun, Fintype.card_fin, pow_two] using card

/-- A per-tag capacity L permits at most L times the bound for tags. -/
theorem packing_with_fibers [DecidableEq G] (U V : Lattice r →+ G)
    (a b : Fin N → Lattice r) (ha : ∀ i, InBox J (a i)) (hb : ∀ i, InBox J (b i))
    (hU : ∀ i, U (a i) = 0) (hV : ∀ i, V (b i) = 0)
    (cross : ∀ i, V (a i) + U (b i) = 0) (L : ℕ)
    (cap : ∀ g : G, (Finset.univ.filter (fun i => V (a i) = g)).card ≤ L) :
    N ^ 2 ≤ (4 * J + 1) ^ r * L ^ 2 := by
  let g (i : Fin N) := V (a i)
  let T := Finset.univ.image g
  have rep : ∀ t : T, ∃ i, g i = t := by
    intro t
    obtain ⟨i, _, hi⟩ := Finset.mem_image.mp t.2
    exact ⟨i, hi⟩
  let s (t : T) := Classical.choose (rep t)
  have sec (t : T) : V (a (s t)) = t := Classical.choose_spec (rep t)
  have inj : Function.Injective (fun t : T => V (a (s t))) := by
    intro x y hxy
    exact Subtype.ext ((sec x).symm.trans (hxy.trans (sec y)))
  have bound := tags U V (fun t => a (s t)) (fun t => b (s t))
    (fun t => ha _) (fun t => hb _) (fun t => hU _) (fun t => hV _) (fun t => cross _) inj
  rw [Fintype.card_coe] at bound
  have total : N ≤ T.card * L := by
    have all : Finset.univ.filter (fun i => g i ∈ T) = Finset.univ := by
      exact Finset.filter_true_of_mem (fun _ h => Finset.mem_image_of_mem g h)
    have count := Finset.sum_card_fiberwise_eq_card_filter Finset.univ T g
    rw [all, Finset.card_univ, Fintype.card_fin] at count
    rw [← count]
    calc
      _ ≤ ∑ _t ∈ T, L := Finset.sum_le_sum (fun t _ => cap t)
      _ = _ := by simp
  exact (Nat.pow_le_pow_left total 2).trans (by rw [mul_pow]; exact Nat.mul_le_mul_right _ bound)

/-- If no short common kernel vector exists, the tag of a center
determines both exponent vectors. -/
theorem packing (U V : Lattice r →+ G) (a b : Fin N → Lattice r)
    (ha : ∀ i, InBox J (a i)) (hb : ∀ i, InBox J (b i))
    (distinct : Function.Injective (fun i => (a i, b i)))
    (hU : ∀ i, U (a i) = 0) (hV : ∀ i, V (b i) = 0)
    (cross : ∀ i, V (a i) + U (b i) = 0)
    (sep : ∀ d, InBox (2 * J) d → U d = 0 → V d = 0 → d = 0) :
    N ^ 2 ≤ (4 * J + 1) ^ r := by
  rw [← Fintype.card_fin N]
  apply tags U V a b ha hb hU hV cross
  intro i p e
  apply distinct
  refine Prod.ext ?_ ?_
  · apply sub_eq_zero.mp
    apply sep _ (box_sub (ha i) (ha p))
    · rw [map_sub, hU, hU, sub_self]
    · rw [map_sub, sub_eq_zero]
      exact e
  · apply sub_eq_zero.mp
    apply sep _ (box_sub (hb i) (hb p))
    · rw [map_sub, sub_eq_zero]
      exact add_left_cancel ((congrArg (· + U (b i)) e.symm).trans
        ((cross i).trans (cross p).symm))
    · rw [map_sub, hV, hV, sub_self]

section Moments

variable {K I : Type*} [CommRing K] [Fintype I]

/-- If integer frequencies have fewer than n+1 possible values, a zero
of order at least n forces the next moment to vanish as well. -/
theorem last_moment (f : I → ℤ) (A : ℤ) (n : ℕ) (c : I → K)
    (supp : ∀ i, c i ≠ 0 → A ≤ f i ∧ f i < A + n)
    (zero : ∀ k : ℕ, k < n → ∑ i, c i * (f i : K)^k = 0) :
    ∑ i, c i * (f i : K)^n = 0 := by
  induction n generalizing c with
  | zero =>
    apply Finset.sum_eq_zero
    intro i _
    have : c i = 0 := by
      by_contra h
      have := supp i h
      omega
    rw [this, zero_mul]
  | succ n ih =>
    let top : ℤ := A + n
    let d (i : I) := c i * ((f i : K) - (top : K))
    have support : ∀ i, d i ≠ 0 → A ≤ f i ∧ f i < A + n := by
      intro i hi
      have neq : c i ≠ 0 := fun e => hi (by simp [d, e])
      have neq' : f i ≠ top := fun e => hi (by simp [d, e])
      have := supp i neq
      unfold top at neq'
      omega
    have step (k : ℕ) : ∑ i, d i * (f i : K)^k =
        (∑ i, c i * (f i : K)^(k+1)) - (top : K) * ∑ i, c i * (f i : K)^k := by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro i _
      unfold d
      ring
    have smaller (k : ℕ) (hk : k < n) : ∑ i, d i * (f i : K)^k = 0 := by
      rw [step, zero (k+1) (by omega), zero k (by omega), mul_zero, sub_zero]
    have z := ih d support smaller
    rw [step, zero n (by omega), mul_zero, sub_zero] at z
    exact z

def freq (d : Lattice r) (h : Fin r → ℕ) : ℤ :=
  ∑ k, d k * (h k : ℤ)

theorem freq_bound {d : Lattice r} {h : Fin r → ℕ} {D : ℕ}
    (hd : InBox (2 * J) d) (hh : ∑ k, h k ≤ D) :
    - (2 * (J : ℤ) * D) ≤ freq d h ∧ freq d h ≤ 2 * (J : ℤ) * D := by
  have lo := Finset.sum_le_sum (s := Finset.univ) (fun k _ =>
    Int.mul_le_mul_of_nonneg_right (hd k).1 (Int.natCast_nonneg (h k)))
  have hi := Finset.sum_le_sum (s := Finset.univ) (fun k _ =>
    Int.mul_le_mul_of_nonneg_right (hd k).2 (Int.natCast_nonneg (h k)))
  rw [← Finset.mul_sum, ← Nat.cast_sum] at lo hi
  have s := Int.mul_le_mul_of_nonneg_left (Int.ofNat_le.mpr hh) (Int.natCast_nonneg (2 * J))
  rw [neg_mul] at lo
  unfold freq
  rw [Nat.cast_mul, Nat.cast_ofNat] at s
  rw [Nat.cast_mul, Nat.cast_ofNat] at lo hi
  exact ⟨(neg_le_neg s).trans lo, hi.trans s⟩

/-- If there are too many centers, some nonzero kernel direction has this
obstruction for every finite collection of degree ≤ D torus monomials. -/
theorem obstruction (U V : Lattice r →+ G) (a b : Fin N → Lattice r)
    (ha : ∀ i, InBox J (a i)) (hb : ∀ i, InBox J (b i))
    (distinct : Function.Injective (fun i => (a i, b i)))
    (hU : ∀ i, U (a i) = 0) (hV : ∀ i, V (b i) = 0)
    (cross : ∀ i, V (a i) + U (b i) = 0)
    (many : (4 * J + 1) ^ r < N ^ 2) :
    ∃ d, d ≠ 0 ∧ InBox (2 * J) d ∧ U d = 0 ∧ V d = 0 ∧
      ∀ (D : ℕ) (h : I → Fin r → ℕ) (c : I → K), (∀ i, ∑ k, h i k ≤ D) →
      (∀ k : ℕ, k < 4 * J * D + 1 → ∑ i, c i * (freq d (h i) : K)^k = 0) →
      ∑ i, c i * (freq d (h i) : K)^(4 * J * D + 1) = 0 := by
  have ex : ∃ d, d ≠ 0 ∧ InBox (2 * J) d ∧ U d = 0 ∧ V d = 0 := by
    by_contra no
    apply (Nat.not_le_of_lt many)
    apply packing U V a b ha hb distinct hU hV cross
    intro d hd u v
    by_contra ne
    exact no ⟨d, ne, hd, u, v⟩
  obtain ⟨d, ne, hd, u, v⟩ := ex
  refine ⟨d, ne, hd, u, v, ?_⟩
  intro D h c deg zero
  apply last_moment _ (-(2 * (J : ℤ) * D)) _ _ _ zero
  intro i _
  have := freq_bound hd (deg i)
  rw [Nat.cast_add, Nat.cast_mul, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_one]
  constructor
  · exact this.1
  · rw [show -(2 * (J : ℤ) * D) + (4 * J * D + 1) = 2 * (J : ℤ) * D + 1 by ring]
    omega

end Moments

#print axioms packing_with_fibers
#print axioms packing
#print axioms obstruction

end Collatz.CenterPacking
