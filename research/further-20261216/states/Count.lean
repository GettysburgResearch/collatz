import Grid
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
Finite counting for INCIDENCES. Incidence only requires enough small
multipliers on actual edges. The point bound remains an explicit hypothesis.
-/

namespace OrbitGrid
open Finset Function

variable {α β : Type} [DecidableEq α]

/-- Count all pairs of a column and an s-subset of its neighbors. -/
theorem count_subsets (X : Finset α) (Y : Finset β) (g : β → Finset α)
    (s B : ℕ) (hg : ∀ j ∈ Y, g j ⊆ X)
    (hb : ∀ S ∈ X.powersetCard s, #(Y.filter (fun j ↦ S ⊆ g j)) ≤ B) :
    ∑ j ∈ Y, (#(g j)).choose s ≤ B * (#X).choose s := by
  calc
    _ = ∑ j ∈ Y, ∑ S ∈ X.powersetCard s, if S ⊆ g j then (1:ℕ) else 0 := by
      refine sum_congr rfl ?_
      intro j hj
      have h : (X.powersetCard s).filter (fun S ↦ S ⊆ g j) = (g j).powersetCard s := by
        ext S
        simp only [mem_filter, mem_powersetCard]
        exact ⟨fun hp ↦ ⟨hp.2, hp.1.2⟩, fun hp ↦ ⟨⟨hp.1.trans (hg j hj), hp.2⟩, hp.1⟩⟩
      rw [sum_boole, h, card_powersetCard, Nat.cast_id]
    _ = ∑ S ∈ X.powersetCard s, ∑ j ∈ Y, if S ⊆ g j then (1:ℕ) else 0 := sum_comm
    _ ≤ ∑ _S ∈ X.powersetCard s, B := by
      refine sum_le_sum ?_
      intro S hS
      rw [sum_boole, Nat.cast_id]
      exact hb S hS
    _ = _ := by rw [sum_const, card_powersetCard, nsmul_eq_mul, Nat.cast_id, mul_comm]

theorem power_bound (s a : ℕ) (hs : 0 < s) :
    a^s ≤ s^s * (1 + s.factorial * a.choose s) := by
  rcases le_total a s with h | h
  · exact (Nat.pow_le_pow_left h _).trans (Nat.le_mul_of_pos_right _ (by omega))
  · have h₁ : a ≤ s*(a+1-s) := by
      have h₂ := Nat.mul_le_mul_right (a-s) hs
      have h₃ : a+1-s = (a-s)+1 := by omega
      rw [h₃, mul_add, mul_one]
      omega
    have h₂ := Nat.pow_sub_le_descFactorial a s
    rw [Nat.descFactorial_eq_factorial_mul_choose] at h₂
    refine (Nat.pow_le_pow_left h₁ s).trans ?_
    rw [mul_pow]
    exact Nat.mul_le_mul_left _ (by omega)

theorem one_term (a M s : ℕ) (hs : 0 < s) :
    a * M^(s-1) ≤ M^s + a^s := by
  rcases le_total a M with h | h
  · have h₁ : a * M^(s-1) ≤ M * M^(s-1) := Nat.mul_le_mul_right _ h
    rw [← pow_succ', Nat.sub_add_cancel hs] at h₁
    omega
  · have h₁ := Nat.mul_le_mul_left a (Nat.pow_le_pow_left h (s-1))
    rw [← pow_succ' a, Nat.sub_add_cancel hs] at h₁
    omega

/-- An integer version of the required power-mean estimate. -/
theorem power_sum (Y : Finset β) (g : β → ℕ) (s : ℕ) (hs : 0 < s) :
    (∑ j ∈ Y, g j)^s ≤ 2^s * (#Y)^(s-1) * ∑ j ∈ Y, (g j)^s := by
  rcases Y.eq_empty_or_nonempty with h | h
  · simp [h, zero_pow hs.ne']
  let M := ∑ j ∈ Y, g j
  have h₁ := sum_le_sum (s := Y) (fun j _ ↦ one_term (2 * #Y * g j) M s hs)
  simp only [sum_add_distrib, sum_const, nsmul_eq_mul, Nat.cast_id, mul_pow, ← mul_sum, ← sum_mul] at h₁
  change 2 * #Y * M * M^(s-1) ≤ _ at h₁
  have h₂ : 2 * #Y * M * M^(s-1) = 2 * #Y * M^s := by
    rw [mul_assoc, ← pow_succ', Nat.sub_add_cancel hs]
  rw [h₂] at h₁
  apply Nat.le_of_mul_le_mul_left _ (card_pos.mpr h)
  change #Y * M^s ≤ _
  have h₃ : #Y * (#Y)^(s-1) = (#Y)^s := by rw [← pow_succ', Nat.sub_add_cancel hs]
  rw [show #Y * (2^s * (#Y)^(s-1) * ∑ j ∈ Y, (g j)^s) =
       2^s * (#Y * (#Y)^(s-1)) * ∑ j ∈ Y, (g j)^s by ring, h₃]
  linarith only [h₁]

/-- If each side has at most Q vertices and each s-set of rows has at
    most B common columns, raise the edge count to the power s. -/
theorem count_edges (X : Finset α) (Y : Finset β) (g : β → Finset α)
    (s B Q : ℕ) (hs : 0 < s) (hx : #X ≤ Q) (hy : #Y ≤ Q)
    (hg : ∀ j ∈ Y, g j ⊆ X)
    (hb : ∀ S ∈ X.powersetCard s, #(Y.filter (fun j ↦ S ⊆ g j)) ≤ B) :
    (∑ j ∈ Y, #(g j))^s ≤ (2*s)^s * (1+B) * Q^(2*s-1) := by
  have ho : Q ≤ Q^s := by
    rcases Nat.eq_zero_or_pos Q with h | h
    · omega
    simpa using (Nat.pow_le_pow_right h hs)
  have h₁ := Nat.mul_le_mul_left s.factorial (count_subsets X Y g s B hg hb)
  rw [mul_left_comm, ← Nat.descFactorial_eq_factorial_mul_choose] at h₁
  have h₂ := Nat.mul_le_mul_left B ((Nat.descFactorial_le_pow (#X) s).trans
    (Nat.pow_le_pow_left hx s))
  have h₃ := sum_le_sum (s := Y) (fun j _ ↦ power_bound s (#(g j)) hs)
  rw [← mul_sum, sum_add_distrib, sum_const, nsmul_eq_mul, Nat.cast_id, mul_one, ← mul_sum] at h₃
  have h₄ : ∑ j ∈ Y, (#(g j))^s ≤ s^s * ((1+B)*Q^s) := by
    refine h₃.trans (Nat.mul_le_mul_left _ ?_)
    rw [add_mul, one_mul]
    exact Nat.add_le_add (hy.trans ho) (h₁.trans h₂)
  refine (power_sum Y (fun j ↦ #(g j)) s hs).trans ?_
  calc
    _ ≤ 2^s * Q^(s-1) * (s^s * ((1+B)*Q^s)) :=
      Nat.mul_le_mul (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hy _)) h₄
    _ = _ := by
      rw [show 2*s-1 = (s-1)+s by omega, pow_add, mul_pow]
      ring

/-- The precise consequence of the point counts needed here.
    No arithmetic theorem is introduced as an axiom. -/
def PointBound (s k M : ℕ) : Prop :=
  ∀ (I J : Type) [Fintype I] [Fintype J], Fintype.card I = s →
    ∀ (d : I → ℚ) (t : J → ℚ), (∃ i, d i = 0) → Injective d → Injective t →
      (∀ j, 0 < t j) → (∀ i j, ∃ y : ℚ, 0 < y ∧ (t j)^k - d i = y^k) →
      Fintype.card J ≤ M

/-- From the affine incidence relation to a power saving on the
    number of edges. Only edges of the given graph are constrained. -/
theorem incidence (X : Finset α) (Y : Finset β) (g : β → Finset α)
    (s k M Q : ℕ) (hs : 0 < s) (hk : k ≠ 0)
    (hx : #X ≤ Q) (hy : #Y ≤ Q) (hg : ∀ j ∈ Y, g j ⊆ X)
    (A : α → ℕ) (C : β → ℕ) (u v : α → β → ℕ)
    (B : ℕ) (H : α → ℕ) (hb : 0 < B) (hsz : ∀ i ∈ X, 2*B*(H i)^3 < A i)
    (he : ∀ j ∈ Y, ∀ i ∈ g j, C j * (v i j)^k = A i * (u i j)^k + B)
    (hu : ∀ j ∈ Y, ∀ i ∈ g j, ∀ a ∈ g j, 0 < u i j ∧ (u i j)^k ≤ H a)
    (hv : ∀ j ∈ Y, ∀ i ∈ g j, ∀ a ∈ g j, 0 < v i j ∧ (v i j)^k ≤ H a)
    (row : ∀ j ∈ Y, ∀ j' ∈ Y, ∀ i ∈ g j, i ∈ g j' → u i j = u i j' → j = j')
    (col : ∀ j ∈ Y, ∀ i ∈ g j, ∀ i' ∈ g j, v i j = v i' j → i = i')
    (points : PointBound s k M) :
    (∑ j ∈ Y, #(g j))^s ≤ (2*s)^s * (1+M) * Q^(2*s-1) := by
  apply count_edges X Y g s M Q hs hx hy hg
  intro S hS
  let Z := Y.filter (fun j ↦ S ⊆ g j)
  change #Z ≤ M
  rcases Z.eq_empty_or_nonempty with hz | hz
  · simp [hz]
  have h₂ := mem_powersetCard.mp hS
  obtain ⟨i₀, hi⟩ := card_pos.mp (show 0 < #S by omega)
  obtain ⟨j₀, hj⟩ := hz
  have hy' (j : Z) : j.1 ∈ Y := (mem_filter.mp j.2).1
  have hf (i : S) (j : Z) : i.1 ∈ g j.1 := (mem_filter.mp j.2).2 i.2
  let i₁ : S := ⟨i₀, hi⟩
  let j₁ : Z := ⟨j₀, hj⟩
  obtain ⟨d, t, hd, hd', ht', ht, hp⟩ := grid i₁ j₁ (fun i ↦ A i.1) (fun j ↦ C j.1)
    (fun i j ↦ u i.1 j.1) (fun i j ↦ v i.1 j.1) B (H i₀) k hk hb
    (fun i j ↦ he _ (hy' j) _ (hf i j))
    (fun i j ↦ hu _ (hy' j) _ (hf i j) _ (hf i₁ j))
    (fun i j ↦ hv _ (hy' j) _ (hf i j) _ (hf i₁ j))
    (hsz _ (h₂.1 hi))
    (fun j j' hh ↦ Subtype.ext (row _ (hy' j) _ (hy' j') _ (hf i₁ j) (hf i₁ j') hh))
    (fun i i' hh ↦ Subtype.ext (col _ (hy' j₁) _ (hf i j₁) _ (hf i' j₁) hh))
  rw [← Fintype.card_coe]
  exact points S Z ((Fintype.card_coe S).trans h₂.2) d t ⟨i₁, hd⟩ hd' ht' ht hp

/-- Apply the preceding count directly to a list of factorized pairs.
    At a pair t, A t = a D and C t = c E absorb the two fixed slopes.
    No graph simplicity assumption, coprimality, or power-freeness is needed. -/
theorem pairs {γ : Type} (P : Finset γ) (A C u v : γ → ℕ)
    (s k M Q B : ℕ) (H : ℕ → ℕ) (hs : 0 < s) (hk : k ≠ 0) (hb : 0 < B)
    (hx : #(P.image A) ≤ Q) (hy : #(P.image C) ≤ Q)
    (hsz : ∀ t ∈ P, 2*B*(H (A t))^3 < A t)
    (he : ∀ t ∈ P, C t * (v t)^k = A t * (u t)^k + B)
    (hu : ∀ t ∈ P, ∀ w ∈ P, C t = C w → 0 < u t ∧ (u t)^k ≤ H (A w))
    (hv : ∀ t ∈ P, ∀ w ∈ P, C t = C w → 0 < v t ∧ (v t)^k ≤ H (A w))
    (distinct : Set.InjOn (fun t ↦ A t * (u t)^k) P)
    (points : PointBound s k M) :
    (#P)^s ≤ (2*s)^s * (1+M) * Q^(2*s-1) := by
  classical
  rcases P.eq_empty_or_nonempty with hz | hz
  · simp [hz, zero_pow hs.ne']
  obtain ⟨t₀, _⟩ := hz
  let F (j : ℕ) := P.filter (fun t ↦ C t = j)
  let g (j : ℕ) := (F j).image A
  have hcard (j : ℕ) : #(g j) = #(F j) := by
    apply card_image_of_injOn
    intro t ht t' ht' ha
    obtain ⟨h₁, h₂⟩ := mem_filter.mp ht
    obtain ⟨h₃, h₄⟩ := mem_filter.mp ht'
    have hn := he t' h₃
    rw [← h₂.trans h₄.symm, ← ha] at hn
    let L := H (A t)
    have h₅ : L ≤ L^3 := by
      rcases Nat.eq_zero_or_pos L with h | h
      · omega
      simpa using (Nat.pow_le_pow_right h (show 1 ≤ 3 by decide))
    have h₆ : B*L < A t := by
      have := Nat.mul_le_mul_left B h₅
      linarith only [this, hsz t h₁, Nat.zero_le (B*L^3)]
    have h₇ := (parallel (he t h₁) hn (hv t h₁ t h₁ rfl).2 (hv t' h₃ t h₁ (h₄.trans h₂.symm)).2 hb h₆).1
    exact distinct h₁ h₃ (congrArg₂ (· * ·) ha h₇)
  have hc : #P = ∑ j ∈ P.image C, #(g j) := by
    simp_rw [hcard]
    exact card_eq_sum_card_image C P
  let pick (i j : ℕ) := if h : i ∈ g j then (mem_image.mp h).choose else t₀
  have pick_spec {i j : ℕ} (h : i ∈ g j) :
      pick i j ∈ P ∧ C (pick i j) = j ∧ A (pick i j) = i := by
    simp only [pick, dif_pos h]
    have hm := (mem_image.mp h).choose_spec
    exact ⟨(mem_filter.mp hm.1).1, (mem_filter.mp hm.1).2, hm.2⟩
  rw [hc]
  refine incidence (P.image A) (P.image C) g s k M Q hs hk hx hy ?_
    id id (fun i j ↦ u (pick i j)) (fun i j ↦ v (pick i j)) B H hb ?_ ?_
    ?_ ?_ ?_ ?_ points
  · intro j _ i hi
    exact mem_image.mpr ⟨_, (pick_spec hi).1, (pick_spec hi).2.2⟩
  · intro i hi
    obtain ⟨t, ht, rfl⟩ := mem_image.mp hi
    exact hsz _ ht
  · intro j _ i hi
    obtain ⟨hp, hC, hA⟩ := pick_spec hi
    simpa only [hC, hA, id_eq] using he _ hp
  · intro j _ i hi a ha
    obtain ⟨hp, hC, _⟩ := pick_spec hi
    obtain ⟨hp', hC', hA'⟩ := pick_spec ha
    simpa only [hA'] using hu _ hp _ hp' (hC.trans hC'.symm)
  · intro j _ i hi a ha
    obtain ⟨hp, hC, _⟩ := pick_spec hi
    obtain ⟨hp', hC', hA'⟩ := pick_spec ha
    simpa only [hA'] using hv _ hp _ hp' (hC.trans hC'.symm)
  · intro j _ j' _ i hi hi' h
    obtain ⟨hp, hC, hA⟩ := pick_spec hi
    obtain ⟨hp', hC', hA'⟩ := pick_spec hi'
    have hl : pick i j = pick i j' := distinct hp hp'
      (congrArg₂ (· * ·) (hA.trans hA'.symm) (congrArg (· ^ k) h))
    exact hC.symm.trans ((congrArg C hl).trans hC')
  · intro j _ i hi i' hi' h
    obtain ⟨hp, hC, hA⟩ := pick_spec hi
    obtain ⟨hp', hC', hA'⟩ := pick_spec hi'
    have hvv : C (pick i j) * (v (pick i j))^k = C (pick i' j) * (v (pick i' j))^k :=
      congrArg₂ (· * ·) (hC.trans hC'.symm) (congrArg (· ^ k) h)
    rw [he _ hp, he _ hp'] at hvv
    have hl : pick i j = pick i' j := distinct hp hp' (Nat.add_right_cancel hvv)
    exact hA.symm.trans ((congrArg A hl).trans hA')

#print axioms count_edges
#print axioms incidence
#print axioms pairs

end OrbitGrid
