import ClockBand
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.Order.Field.Power
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity

/-! The full criterion in the second row of RIGHT §4 at depths 4*j,
using expression (6) in parity-count coordinates. -/

namespace CorrectionSampling.Right
open ClockBand Finset

def AllReach : Prop := ∀ x : ℕ, 0 < x → ∃ u, state x u = 1

def term (j x t : ℕ) : ℚ :=
  if 0 < x ∧ x % 2 = 1 ∧ x ≤ 2^(4*j) ∧ t ≤ 12*j ∧ grade x t = 4*j
  then 1 / ((x:ℚ) + 2^t / 2^(7*j))^2
  else 0

def probe (j : ℕ) : ℚ :=
  ∑ x ∈ range (2^(4*j)+1), ∑ t ∈ range (12*j+1), term j x t

def Small : Prop :=
  ∀ K M : ℕ, 0 < K → ∃ j ≥ M, (K:ℚ) * probe j < 1

theorem nn (j x t : ℕ) : 0 ≤ term j x t := by
  unfold term
  split <;> positivity

private theorem crossing {x k u : ℕ} (h : k ≤ grade x u) :
    ∃ t ≤ u, grade x t = k := by
  induction u with
  | zero => exact ⟨0, le_rfl, by rw [grade] at *; omega⟩
  | succ u ih =>
    by_cases a : k ≤ grade x u
    · obtain ⟨t, ht, he⟩ := ih a
      exact ⟨t, by omega, he⟩
    · exact ⟨u+1, le_rfl, by rw [grade] at *; unfold bit at *; omega⟩

private theorem boundClock {x j : ℕ} (hx : 0 < x)
    (hf : ∀ t, state x t ≠ 1) (hj : x ≤ j) :
    ∃ t ≤ 7*j+x, grade x t = 4*j := by
  have hm : 10^(4*j) < 2^(7*j) * 3^(4*j) := by
    rw [pow_mul, pow_mul, pow_mul, ← mul_pow]
    exact Nat.pow_lt_pow_left (by decide) (by omega)
  apply crossing
  by_contra! hh
  obtain ⟨t, _, ht⟩ := detect hx
    (Nat.lt_two_pow_self (n := x)).le hm hh.le
  exact hf t ht

theorem lower {x j : ℕ} (hx : 0 < x) (ho : x % 2 = 1)
    (hf : ∀ t, state x t ≠ 1) (hj : x ≤ j) :
    1 ≤ ((x:ℚ) + 2^x)^2 * probe j := by
  obtain ⟨t, ht, hg⟩ := boundClock hx hf hj
  have hb : x ≤ 2^(4*j) :=
    le_trans (by omega : x ≤ 4*j) Nat.lt_two_pow_self.le
  have h1 : term j x t ≤ probe j := by
    have hm : t ∈ range (12*j+1) := by simp only [mem_range]; omega
    have hn : x ∈ range (2^(4*j)+1) := by simp only [mem_range]; omega
    unfold probe
    exact le_trans (single_le_sum (f := fun t => term j x t)
      (fun i _ => nn j x i) hm)
      (single_le_sum (f := fun y => ∑ u ∈ range (12*j+1), term j y u)
        (fun y _ => sum_nonneg (fun u _ => nn j y u)) hn)
  unfold term at h1
  rw [ite_eq_left ⟨hx, ho, hb, by omega, hg⟩] at h1
  have ha : (2:ℚ)^t / 2^(7*j) ≤ 2^x := by
    rw [div_le_iff₀ (by positivity), mul_comm, ← pow_add]
    gcongr
    norm_num
  rw [mul_comm, ← div_le_iff₀ (by positivity)]
  apply le_trans _ h1
  apply one_div_le_one_div_of_le (by positivity)
  gcongr

theorem force (hs : Small) : AllReach := by
  intro x hx
  induction x using Nat.strong_induction_on with
  | ind x ih =>
    by_cases ho : x % 2 = 1
    · by_contra! hf
      obtain ⟨j,hj,hm⟩ := hs ((x+2^x)^2) x (by positivity)
      push_cast at hm
      exact (not_lt_of_ge (lower hx ho hf hj)) hm
    · have he : T x = x/2 := by
        rw [T, bit, show x%2=0 by omega]; simp
      obtain ⟨u, hu⟩ := ih (T x) (by omega) (by omega)
      have hshift (i : ℕ) : state x (i+1) = state (T x) i := by
        induction i with
        | zero => rfl
        | succ i hi => rw [state, hi]; rfl
      exact ⟨u+1,(hshift u).trans hu⟩

/-- A finite observation of C(x) for each x up to B gives a uniform
lower bound on time t above the frequency threshold. -/
private theorem hitBound {x u : ℕ} (hx : 0 < x) (h : state x u = 1) (t : ℕ) :
    2*grade x t ≤ t + 2*grade x u + 1 := by
  by_cases ht : t ≤ u
  · have mono : ∀ a b, a ≤ b → grade x a ≤ grade x b := by
      intro a b hab
      induction b, hab using Nat.le_induction with
      | base => exact le_rfl
      | succ b hb ih => rw [grade]; omega
    have := mono t u ht
    omega
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (show u ≤ t by omega)
  clear ht
  have hc : state x (u+d) + 2*grade x u + d =
      2*grade x (u+d) + 1 ∧ state x (u+d) ≤ 2 := by
    induction d with
    | zero => simp [h, Nat.add_comm]
    | succ d ih =>
      have hp := ih.2
      have hq : 0 < state x (u+d) := positive hx _
      rw [← Nat.add_assoc u d 1, state, grade]
      rcases (show state x (u+d) = 1 ∨ state x (u+d) = 2 by omega) with he|he
      · rw [he, show T 1 = 2 by decide, show bit 1 = 1 by decide]
        omega
      · rw [he, show T 2 = 1 by decide, show bit 2 = 0 by decide]
        omega
  omega

def Late (B n : ℕ) : Prop :=
  ∀ x : ℕ, 0 < x → x ≤ B → ∀ j ≥ n, ∀ t, grade x t = 4*j → 7*j+B ≤ t

private theorem eventuallyLate (h : AllReach) (B : ℕ) : ∃ n, Late B n := by
  have aux (a : ℕ) : ∃ n, ∀ x : ℕ, 0 < x → x ≤ a →
      ∀ j ≥ n, ∀ t, grade x t = 4*j → 7*j+B ≤ t := by
    induction a with
    | zero => exact ⟨0, by intros; omega⟩
    | succ a ih =>
      obtain ⟨n,hn⟩ := ih
      obtain ⟨u,hu⟩ := h (a+1) (by omega)
      refine ⟨n+B+2*grade (a+1) u+1, ?_⟩
      intro x hx ha j hj t he
      by_cases hs : x = a+1
      · subst x
        have := hitBound (by omega) hu t
        omega
      · exact hn x hx (by omega) j (by omega) t he
  exact aux B

def cap (B x : ℕ) : ℚ := 8 / ((B:ℚ)+x)
def diff (B x : ℕ) : ℚ := cap B x - cap B (x+1)

private theorem kernel {v z : ℚ} (hz : 1 ≤ z) (hv : z ≤ 2*v) :
    1/v^2 ≤ 8/z - 8/(z+1) := by
  have hp : 0 < z := by linarith
  have hq : 0 < v := by linarith
  field_simp
  nlinarith [sq_nonneg (2*v-z), mul_nonneg (show 0 ≤ 2*v-z by linarith)
      (show 0 ≤ 2*v+z by linarith)]

private theorem termCap {B n j : ℕ} (hb : 0 < B) (hl : Late B n)
    (hj : n ≤ j) (x t : ℕ) : term j x t ≤ diff B x := by
  unfold diff cap
  push_cast
  rw [← add_assoc]
  have hm : (1:ℚ) ≤ (B:ℚ)+x := by exact_mod_cast (show 1 ≤ B+x by omega)
  unfold term
  split
  · next h =>
      apply kernel hm
      by_cases hx : x ≤ B
      · have ht := hl x h.1 hx j hj t h.2.2.2.2
        have hk : (B:ℚ) ≤ (2:ℚ)^t/2^(7*j) := by
          rw [le_div_iff₀ (by positivity)]
          calc
            (B:ℚ) * 2^(7*j) ≤ (2:ℚ)^B * 2^(7*j) := by
              apply mul_le_mul_of_nonneg_right _ (by positivity)
              exact_mod_cast (Nat.lt_two_pow_self (n := B)).le
            _ ≤ (2:ℚ)^t := by rw [← pow_add, Nat.add_comm]; gcongr; norm_num
        linarith [show (0:ℚ) ≤ x by positivity]
      · have he : (B:ℚ) ≤ x := by exact_mod_cast (show B ≤ x by omega)
        linarith [show 0 < (2:ℚ)^t/2^(7*j) by positivity]
  · exact sub_nonneg.mpr (div_le_div_of_nonneg_left (by norm_num)
        (by linarith) (by linarith))

/-- A given x and t can occur at only one depth. -/
private theorem uniqueCap {B n N : ℕ} (hb : 0 < B) (hl : Late B n)
    (hN : n ≤ N) (x t : ℕ) : (∑ j ∈ Ico N (2*N), term j x t) ≤ diff B x := by
  by_cases h : ∃ j ∈ Ico N (2*N), grade x t = 4*j
  · obtain ⟨j, hj, hg⟩ := h
    rw [sum_eq_single_of_mem j hj]
    · exact termCap hb hl (hN.trans (mem_Ico.mp hj).1) _ _
    · intro k _ hk
      unfold term
      split <;> first | omega | rfl
  · rw [sum_eq_zero]
    · exact (nn n x t).trans (termCap hb hl le_rfl _ _)
    · intro k hk
      unfold term
      exact ite_eq_right (by
        intro ha
        exact (h ⟨k,hk,ha.2.2.2.2⟩).elim)

private theorem extendProbe {N j : ℕ} (hj : j ∈ Ico N (2*N)) :
    probe j ≤ ∑ t ∈ range (24*N), ∑ x ∈ range (2^(8*N)+1), term j x t := by
  have hr := (mem_Ico.mp hj).2
  unfold probe
  rw [sum_comm]
  have ht : range (12*j+1) ⊆ range (24*N) := range_mono (by omega)
  have hx : range (2^(4*j)+1) ⊆ range (2^(8*N)+1) := by
    apply range_mono
    apply Nat.add_le_add_right
    exact Nat.pow_le_pow_right (by decide) (by omega)
  apply le_trans (sum_le_sum_of_subset_of_nonneg ht
    (fun t _ _ => sum_nonneg (fun x _ => nn j x t)))
  exact sum_le_sum (fun t _ => sum_le_sum_of_subset_of_nonneg hx
    (fun x _ _ => nn j x t))

theorem block {B n N : ℕ} (hb : 0 < B) (hl : Late B n)
    (hN : n ≤ N) :
    (∑ j ∈ Ico N (2*N), probe j) ≤ (24*(N:ℚ))*(8/(B:ℚ)) := by
  apply le_trans (sum_le_sum (fun _ hj => extendProbe hj))
  rw [sum_comm]
  calc
    _ ≤ ∑ _t ∈ range (24*N), 8 / (B:ℚ) := by
      refine sum_le_sum fun t _ => ?_
      rw [sum_comm]
      apply le_trans (sum_le_sum (fun x _ => uniqueCap hb hl hN x t))
      unfold diff
      rw [sum_range_sub']
      unfold cap
      simp only [Nat.cast_zero, add_zero]
      exact sub_le_self _ (by positivity)
    _ = _ := by simp

theorem converse (h : AllReach) : Small := by
  intro K M hk
  let B := 193*K
  have hb : 0 < B := by unfold B; omega
  obtain ⟨n, hn⟩ := eventuallyLate h B
  let N := M+n+1
  have hp : 0 < N := by unfold N; omega
  have hN : n ≤ N := by unfold N; omega
  have hsum : (∑ j ∈ Ico N (2*N), probe j) ≤
      ∑ _j ∈ Ico N (2*N), (24:ℚ)*(8/(B:ℚ)) := by
    apply (block hb hn hN).trans
    rw [sum_const, Nat.card_Ico, show 2*N-N = N by omega, nsmul_eq_mul]
    exact le_of_eq (by ring)
  have hne : (Ico N (2*N)).Nonempty := ⟨N, mem_Ico.mpr ⟨le_rfl, by omega⟩⟩
  obtain ⟨j, hj, hv⟩ := exists_le_of_sum_le hne hsum
  refine ⟨j, le_trans (by unfold N; omega) (mem_Ico.mp hj).1, ?_⟩
  apply lt_of_le_of_lt (mul_le_mul_of_nonneg_left hv (by positivity : (0:ℚ) ≤ K))
  unfold B
  push_cast
  field_simp
  norm_num

/-- This is a criterion. An unconditional proof of Small is missing. -/
theorem faultTest : AllReach ↔ Small := ⟨converse, force⟩

#print axioms faultTest
end CorrectionSampling.Right
