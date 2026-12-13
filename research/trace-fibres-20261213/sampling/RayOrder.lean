import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/-!
The deterministic order implication of RAYS §4 on a finite interval.
The hypotheses are a high merger at any tie, a high merger at small
normalized gaps on selected dates, and a bound on the signed average.
No estimate for how often these hypotheses hold is formalized here.
-/

namespace CorrectionSampling.RayOrder

def T (x : ℕ) : ℕ := (3^(x%2)*x+x%2)/2

def raw (x : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | t+1 => raw x t + x (t+1)%2

def gap (x z : ℕ → ℕ) (j k t : ℕ) : ℤ :=
  (j:ℤ)+raw x t-k-raw z t

def met (x z : ℕ → ℕ) (j k b : ℕ) : Prop :=
  ∃ t ≥ b, x t = z t ∧ gap x z j k t = 0

theorem inward {x z : ℕ → ℕ} {j k t : ℕ}
    (hx : ∀ i < t, T (x (i+1)) = x i) (hz : ∀ i < t, T (z (i+1)) = z i)
    (he : x t = z t) (hg : gap x z j k t = 0) :
    j = k ∧ ∀ i ≤ t, x i = z i := by
  induction t with
  | zero =>
    simp [gap, raw] at hg
    exact ⟨by omega, fun i hi => by simpa [show i = 0 by omega] using he⟩
  | succ t ih =>
    have h : x t = z t := by rw [← hx t (by omega), ← hz t (by omega), he]
    have g : gap x z j k t = 0 := by
      unfold gap at *
      rw [raw, raw, he] at hg
      omega
    obtain ⟨hj,hi⟩ := ih (fun i e => hx i (by omega)) (fun i e => hz i (by omega)) h g
    refine ⟨hj, fun i e => ?_⟩
    rcases Nat.eq_or_lt_of_le e with h'|h'
    · rw [h']
      exact he
    · exact hi i (by omega)

theorem sign {x z : ℕ → ℕ} {j k L U : ℕ}
    (hn : ∀ i, L ≤ i → i ≤ U → gap x z j k i ≠ 0)
    (hp : 0 < gap x z j k L) :
    ∀ i, L ≤ i → i ≤ U → 0 < gap x z j k i := by
  intro i hi
  induction i, hi using Nat.le_induction with
  | base => exact fun _ => hp
  | succ i hi ih =>
    intro hu
    specialize ih (by omega)
    have h := hn (i+1) (by omega) hu
    have step : gap x z j k i ≤ gap x z j k (i+1)+1 := by
      unfold gap
      rw [raw, raw]
      omega
    omega

private theorem lower (D G : Finset ℕ) (w f : ℕ → ℝ) (r : ℝ)
    (h : G ⊆ D) (hw : ∀ i ∈ D, 0 ≤ w i) (hf : ∀ i ∈ D, 0 ≤ f i)
    (hg : ∀ i ∈ G, r ≤ |w i * f i|) :
    r * G.card ≤ ∑ i ∈ D, w i * f i := by
  have hpos : ∀ i ∈ D, 0 ≤ w i * f i := fun i hi => mul_nonneg (hw i hi) (hf i hi)
  calc
    _ = ∑ _i ∈ G, r := by simp [mul_comm]
    _ ≤ ∑ i ∈ G, w i * f i := by
      apply Finset.sum_le_sum
      intro i hi
      simpa [abs_of_nonneg (hpos i (h hi))] using hg i hi
    _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg h (fun i hi _ => hpos i hi)

theorem force {x z : ℕ → ℕ} {j k b L U : ℕ}
    (hx : ∀ i, T (x (i+1)) = x i) (hz : ∀ i, T (z (i+1)) = z i)
    (D G : Finset ℕ) (w : ℕ → ℝ) (r : ℝ)
    (hLU : L ≤ U) (hD : ∀ i ∈ D, L ≤ i ∧ i ≤ U) (hG : G ⊆ D)
    (hw : ∀ i ∈ D, 0 ≤ w i)
    (htie : ∀ i, L ≤ i → i ≤ U → gap x z j k i = 0 → met x z j k b)
    (hsmall : ∀ i ∈ G, |w i * (gap x z j k i : ℝ)| ≤ r → met x z j k b)
    (havg : |∑ i ∈ D, w i * (gap x z j k i : ℝ)| < r * G.card) :
    j = k ∧ ∀ i ≤ b, x i = z i := by
  suffices hm : met x z j k b by
    obtain ⟨t,ht,h,g⟩ := hm
    obtain ⟨e,hi⟩ := inward (fun i _ => hx i) (fun i _ => hz i) h g
    exact ⟨e, fun i h' => hi i (by omega)⟩
  by_contra hbad
  have hne : ∀ i, L ≤ i → i ≤ U → gap x z j k i ≠ 0 :=
    fun i hi hu h => hbad (htie i hi hu h)
  have hlarge : ∀ i ∈ G, r ≤ |w i * (gap x z j k i : ℝ)| :=
    fun i hi => le_of_not_gt (fun hh => hbad (hsmall i hi hh.le))
  obtain ⟨hl,hr⟩ := abs_lt.mp havg
  rcases lt_or_gt_of_ne (hne L le_rfl hLU) with hl'|hr'
  · have hneg (i : ℕ) : gap z x k j i = -gap x z j k i := by unfold gap; omega
    have pos := sign (x := z) (z := x) (j := k) (k := j) (L := L) (U := U)
      (fun i hi hu => by rw [hneg]; exact neg_ne_zero.mpr (hne i hi hu))
      (by rw [hneg]; omega)
    have h := lower D G w (fun i => -(gap x z j k i : ℝ)) r hG hw
      (fun i hi => by
        have hp := (pos i (hD i hi).1 (hD i hi).2).le
        rw [hneg] at hp
        exact_mod_cast hp)
      (fun i hi => by simpa [mul_neg] using hlarge i hi)
    simp only [mul_neg, Finset.sum_neg_distrib] at h
    linarith
  · have pos := sign hne hr'
    exact (not_le.mpr hr) (lower D G w (fun i => (gap x z j k i : ℝ)) r hG hw
      (fun i hi => by exact_mod_cast (pos i (hD i hi).1 (hD i hi).2).le) hlarge)

end CorrectionSampling.RayOrder
