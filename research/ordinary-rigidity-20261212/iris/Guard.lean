import Mathlib.Data.Nat.ModEq
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
Finite excursion code used in Section 1 of GUARD.md.
B bounds the ratios 2^(T i) / 3^i before the last step.
The choice of k uses the slightly longer interval of width m * B,
which adds O(log m) bits to the asymptotic code.
-/

namespace Guard

open Finset

structure Piece (m t Y B : ℕ) where
  x : ℕ → ℕ
  T : ℕ → ℕ
  inc : StrictMono T
  start : T 0 = 0
  total : T m = t
  terminal : x m = Y
  step : ∀ i < m, 2 ^ (T (i+1) - T i) * x (i+1) = 3 * x i + 1
  bound : ∀ i < m, 2 ^ T i ≤ B * 3 ^ i

namespace Piece

variable {m t Y B k q : ℕ}

def carry (p : Piece m t Y B) : ℕ → ℕ
  | 0 => 0
  | i + 1 => 3 * p.carry i + 2 ^ p.T i

theorem transport (p : Piece m t Y B) (i : ℕ) (hi : i ≤ m) :
    2 ^ p.T i * p.x i = 3 ^ i * p.x 0 + p.carry i := by
  induction i with
  | zero => simp [p.start, carry]
  | succ i ih =>
    have le : p.T i ≤ p.T (i+1) := p.inc.monotone (by omega)
    calc
      _ = 2 ^ p.T i * (2 ^ (p.T (i+1) - p.T i) * p.x (i+1)) := by
        rw [← mul_assoc, ← pow_add, Nat.add_sub_of_le le]
      _ = 3 * (2 ^ p.T i * p.x i) + 2 ^ p.T i := by
        rw [p.step i hi]
        ring
      _ = _ := by rw [ih (by omega), carry, pow_succ]; ring

theorem carry_le (p : Piece m t Y B) (i : ℕ) (hi : i ≤ m) :
    p.carry i ≤ 3 ^ i * (i * B) := by
  induction i with
  | zero => simp [carry]
  | succ i ih =>
    rw [carry]
    calc
      _ ≤ 3 * (3 ^ i * (i * B)) + B * 3 ^ i :=
        Nat.add_le_add (Nat.mul_le_mul_left _ (ih (by omega))) (p.bound i hi)
      _ ≤ _ := by rw [pow_succ]; nlinarith [Nat.zero_le (B * 3 ^ i)]

theorem endpoint (p : Piece m t Y B) :
    2 ^ t * Y = 3 ^ m * p.x 0 + p.carry m := by
  simpa [p.total, p.terminal] using p.transport m (le_refl _)

theorem close (p r : Piece m t Y B) : p.x 0 ≤ r.x 0 + m * B := by
  apply Nat.le_of_mul_le_mul_left _ (show 0 < 3 ^ m by positivity)
  rw [Nat.mul_add]
  calc
    _ ≤ 2 ^ t * Y := p.endpoint.symm ▸ Nat.le_add_right _ _
    _ ≤ _ := by rw [r.endpoint]; exact Nat.add_le_add_left (r.carry_le m (le_refl _)) _

/-- Positions of the odd inputs before time k. -/
def mask (p : Piece m t Y B) (k : ℕ) : Finset ℕ :=
  ((range m).image p.T).filter (· < k)

theorem subset (p : Piece m t Y B) : p.mask k ⊆ range k := by
  intro i hi
  exact mem_range.mpr (mem_filter.mp hi).2

theorem size (p : Piece m t Y B) (hq : q ≤ m) (limit : p.T q ≤ k) :
    q ≤ (p.mask k).card := by
  have sub : (range q).image p.T ⊆ p.mask k := by
    intro i hi
    obtain ⟨j,hj,rfl⟩ := mem_image.mp hi
    have lt := mem_range.mp hj
    exact mem_filter.mpr ⟨mem_image.mpr ⟨j,mem_range.mpr (by omega),rfl⟩,
      lt_of_lt_of_le (p.inc lt) limit⟩
  simpa [card_image_of_injective _ p.inc.injective] using card_le_card sub

private theorem one_le (p r : Piece m t Y B) {i : ℕ} (hi : i < m)
    (he : p.mask k = r.mask k) (small : p.T i < k)
    (prev : ∀ j < i, min (p.T j) k = min (r.T j) k) :
    r.T i ≤ p.T i := by
  have hmem : p.T i ∈ p.mask k :=
    mem_filter.mpr ⟨mem_image.mpr ⟨i,mem_range.mpr hi,rfl⟩,small⟩
  rw [he] at hmem
  obtain ⟨j,_,hj⟩ := mem_image.mp (mem_filter.mp hmem).1
  have ij : i ≤ j := by
    by_contra! h
    have := p.inc h
    have := prev j h
    omega
  exact (r.inc.monotone ij).trans_eq hj

theorem clipped (p r : Piece m t Y B) (he : p.mask k = r.mask k) (i : ℕ)
    (hi : i < m) : min (p.T i) k = min (r.T i) k := by
  induction i using Nat.strong_induction_on with
  | ind i ih =>
    have prev : ∀ j < i, min (p.T j) k = min (r.T j) k :=
      fun j hj => ih j hj (by omega)
    have l := fun (sm : p.T i < k) => one_le p r hi he sm prev
    have u := fun (sm : r.T i < k) =>
      one_le r p hi he.symm sm (fun j hj => (prev j hj).symm)
    omega

theorem same_carry (p r : Piece m t Y B) (he : p.mask k = r.mask k)
    (i : ℕ) (hi : i ≤ m) : p.carry i ≡ r.carry i [MOD 2 ^ k] := by
  induction i with
  | zero => exact Nat.ModEq.rfl
  | succ i ih =>
    rw [carry, carry]
    apply (Nat.ModEq.mul_left 3 (ih (by omega))).add
    have := p.clipped r he i hi
    by_cases sm : p.T i < k
    · rw [show p.T i = r.T i by omega]
    · exact (Nat.modEq_zero_iff_dvd.mpr (pow_dvd_pow 2 (show k ≤ p.T i by omega))).trans
        (Nat.modEq_zero_iff_dvd.mpr (pow_dvd_pow 2 (show k ≤ r.T i by omega))).symm

theorem identify (p r : Piece m t Y B) (width : m * B < 2 ^ k)
    (he : p.mask k = r.mask k) : p.x 0 = r.x 0 := by
  have hc : (2 ^ k).gcd (3 ^ m) = 1 :=
    (((show Nat.Coprime 2 3 by decide).pow_left k).pow_right m).gcd_eq_one
  have hm : p.x 0 ≡ r.x 0 [MOD 2 ^ k] := by
    apply Nat.ModEq.cancel_left_of_coprime hc
    apply (p.same_carry r he m (le_refl _)).add_right_cancel
    rw [← p.endpoint, ← r.endpoint]
  apply hm.eq_of_abs_lt
  have := p.close r
  have := r.close p
  rw [abs_lt]
  omega

end Piece

def mass (a b k : ℕ) (s : Finset ℕ) := a ^ s.card * b ^ (k - s.card)

theorem mass_total (a b k : ℕ) :
    ∑ s ∈ (range k).powerset, mass a b k s = (a+b)^k := by
  let f : ℕ → ℕ := fun _ => a
  let g : ℕ → ℕ := fun _ => b
  rw [show (a+b)^k = ∏ i ∈ range k, (f i + g i) by simp [f,g], prod_add]
  apply sum_congr rfl
  intro s hs
  simp only [mass, f, g, prod_const, card_sdiff_of_subset (mem_powerset.mp hs), card_range]

theorem mass_lower {a b k q : ℕ} {s : Finset ℕ} (sub : s ⊆ range k)
    (hq : q ≤ s.card) (ba : b ≤ a) : a ^ q * b ^ (k-q) ≤ mass a b k s := by
  have hsk := card_le_card sub
  rw [card_range] at hsk
  let d := s.card-q
  have sd : q + d = s.card := by unfold d; omega
  have kd : k-q=d+(k-s.card) := by omega
  unfold mass
  conv_rhs => lhs; rw [← sd, pow_add]
  rw [kd, pow_add, ← mul_assoc]
  exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left ba d))

/-- The integer form of the binomial estimate in GUARD (3). Use e.g.
a = 4 and b = 3 when the barrier is 7/4. -/
theorem excursion {ι : Type*} (s : Finset ι) {m t Y B k q a b : ℕ}
    (p : ι → Piece m t Y B) (distinct : Set.InjOn (fun i => (p i).x 0) ↑s)
    (width : m * B < 2 ^ k) (hq : q ≤ m) (limit : ∀ i ∈ s, (p i).T q ≤ k)
    (ba : b ≤ a) : s.card * (a ^ q * b ^ (k-q)) ≤ (a+b)^k := by
  let code (i : ι) := (p i).mask k
  have hi : Set.InjOn code ↑s := by
    intro i hi j hj he
    apply distinct hi hj
    exact (p i).identify (p j) width he
  have sub : s.image code ⊆ (range k).powerset := by
    intro c hc
    obtain ⟨i,_,rfl⟩ := mem_image.mp hc
    exact mem_powerset.mpr (p i).subset
  calc
    _ = ∑ _ ∈ s, a ^ q * b ^ (k-q) := by simp
    _ ≤ ∑ i ∈ s, mass a b k (code i) :=
      sum_le_sum fun i h => mass_lower (p i).subset ((p i).size hq (limit i h)) ba
    _ = ∑ c ∈ s.image code, mass a b k c := (sum_image hi).symm
    _ ≤ ∑ c ∈ (range k).powerset, mass a b k c := sum_le_sum_of_subset sub
    _ = _ := mass_total _ _ _

#print axioms excursion

end Guard
