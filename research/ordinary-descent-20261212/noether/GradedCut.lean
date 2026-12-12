import Mathlib.Topology.Order.Real
import Mathlib.Tactic.Linarith
import Mathlib.Data.Set.Finite.Basic

/-!
The ordered argument for normalized values on an escaping component.
The assumptions on a walk express small jumps outside finite sets and
uniform convergence to one at large positive grades. See GRADED.md.
-/
namespace GradedCut

structure Walk (X : Type*) where
  g : X → ℤ
  u : X → ℝ
  S : X → X
  grade : ∀ x, g (S x) = g x + 1
  up : ∀ x, u x < u (S x)
  pos : ∀ x, 0 < u x
  cap : ∀ x, u x < 1
  small : ∀ d : ℝ, 0 < d → {x | d ≤ u (S x) - u x}.Finite
  late : ∀ t : ℝ, t < 1 → ∃ J : ℤ, ∀ x, J ≤ g x → t < u x

variable {X : Type*} (W : Walk X)

def tail (j : ℤ) : Set ℝ := {v | v = 1 ∨ ∃ x, j ≤ W.g x ∧ W.u x = v}

def slice (j : ℤ) : Set ℝ := {v | ∃ x, W.g x = j ∧ W.u x = v}

def crossing (t : ℝ) (j : ℤ) : Set X :=
  {x | j ≤ W.g x ∧ W.u x ≤ t ∧ t < W.u (W.S x)}

def limitPoint (A : Set ℝ) (t : ℝ) : Prop :=
  ∀ d : ℝ, 0 < d → ∃ v ∈ A, v ≠ t ∧ |v - t| < d

def adherent (A : Set ℝ) (t : ℝ) : Prop :=
  ∀ d : ℝ, 0 < d → ∃ v ∈ A, |v - t| < d

def lifts : Prop := ∀ y (d : ℝ), 0 < d →
  ∃ x, W.S x = y ∧ W.u y - d < W.u x

private theorem finite_sep (t : ℝ) {A : Set X} (hA : A.Finite) :
    ∃ d : ℝ, 0 < d ∧ ∀ x ∈ A, W.u x ≠ t → d ≤ |W.u x - t| := by
  induction A, hA using Set.Finite.induction_on with
  | empty => exact ⟨1, by norm_num, by simp⟩
  | @insert x A _ _ ih =>
    obtain ⟨d, hd, h⟩ := ih
    by_cases hx : W.u x = t
    · refine ⟨d, hd, ?_⟩
      intro y hy hn
      rcases hy with hxy | hy
      · exact (hn (by rw [hxy, hx])).elim
      · exact h y hy hn
    · refine ⟨min d |W.u x - t|, lt_min hd (abs_pos.mpr (sub_ne_zero.mpr hx)), ?_⟩
      intro y hy hn
      rcases hy with hxy | hy
      · rw [hxy]
        exact min_le_right _ _
      · exact (min_le_left _ _).trans (h y hy hn)

private def sep (j : ℤ) (t : ℝ) (P : ℝ → Prop) : Prop :=
  ∃ d : ℝ, 0 < d ∧ ∀ x, j ≤ W.g x → P (W.u x) → d ≤ |W.u x - t|

private theorem pull (j : ℤ) (t : ℝ) (P : ℝ → Prop)
    (hne : ∀ v, P v → v ≠ t)
    (hup : ∀ x, j ≤ W.g x → P (W.u x) → P (W.u (W.S x)))
    (h : sep W (j+1) t P) : sep W j t P := by
  obtain ⟨d, hd, hh⟩ := h
  obtain ⟨r, hr, hs⟩ := finite_sep W t (W.small (d/2) (by linarith))
  refine ⟨min r (d/2), lt_min hr (by linarith), ?_⟩
  intro x hx hp
  by_cases hl : d/2 ≤ W.u (W.S x) - W.u x
  · exact (min_le_left _ _).trans (hs x hl (hne _ hp))
  · have ha := hh (W.S x) (by rw [W.grade]; omega) (hup x hx hp)
    refine (min_le_right _ _).trans ?_
    by_contra! ha'
    have hi := abs_sub_lt_iff.mp ha'
    apply (not_lt_of_ge ha)
    exact abs_sub_lt_iff.mpr ⟨by linarith, by linarith [W.up x]⟩

private theorem separation (j : ℤ) (t : ℝ) (ht : t < 1) (P : ℝ → Prop)
    (hne : ∀ v, P v → v ≠ t)
    (hup : ∀ x, j ≤ W.g x → P (W.u x) → P (W.u (W.S x))) :
    sep W j t P := by
  obtain ⟨J,hJ⟩ := W.late ((t+1)/2) (by linarith)
  suffices hi : ∀ n : ℕ, ∀ k : ℤ, j ≤ k → J ≤ k + n → sep W k t P by
    exact hi (J-j).toNat j (by omega) (by omega)
  intro n
  induction n with
  | zero =>
    intro k _ hk
    refine ⟨(1-t)/2, by linarith, ?_⟩
    intro x hx _
    exact le_trans (by linarith [hJ x (by omega)]) (le_abs_self _)
  | succ n ih =>
    intro k hk hk'
    exact pull W k t P hne (fun x h ↦ hup x (by omega))
      (ih (k+1) (by omega) (by omega))

theorem right_gap (j : ℤ) (t : ℝ) (ht : t < 1) :
    ∃ d : ℝ, 0 < d ∧ ∀ v ∈ tail W j, t < v → t+d ≤ v := by
  obtain ⟨r,hr,h⟩ := separation W j t ht (fun v ↦ t < v)
    (fun _ hv ↦ ne_of_gt hv) (fun x _ h ↦ h.trans (W.up x))
  refine ⟨min (1-t) r, lt_min (by linarith) hr, ?_⟩
  rintro v (rfl | ⟨x,hx,rfl⟩) hv
  · linarith [min_le_left (1-t) r]
  · have hs := h x hx hv
    rw [abs_of_pos (sub_pos.mpr hv)] at hs
    linarith [min_le_right (1-t) r]

theorem well_ordered (j : ℤ) (A : Set ℝ) (hA : A ⊆ tail W j) (ha : A.Nonempty) :
    ∃ t ∈ A, ∀ v ∈ A, t ≤ v := by
  have hb : BddBelow A := by
    refine ⟨0, ?_⟩
    intro v hv
    rcases hA hv with rfl | ⟨x,_,rfl⟩
    · norm_num
    · exact (W.pos x).le
  refine ⟨sInf A, ?_, fun _ hv ↦ csInf_le hb hv⟩
  by_contra h
  have hi (v : ℝ) (hv : v ∈ A) : sInf A < v :=
    lt_of_le_of_ne (csInf_le hb hv) (fun he ↦ h (he.symm ▸ hv))
  have ht : sInf A < 1 := by
    obtain ⟨v,hv⟩ := ha
    have hl := hi v hv
    rcases hA hv with rfl | ⟨x,_,rfl⟩
    · exact hl
    · exact hl.trans (W.cap x)
  obtain ⟨d,hd,hh⟩ := right_gap W j (sInf A) ht
  obtain ⟨v,hv,hl⟩ := exists_lt_of_csInf_lt ha (show sInf A < sInf A + d by linarith)
  exact (not_lt_of_ge (hh v (hA hv) (hi v hv))) hl

theorem finite_cut (j : ℤ) (t : ℝ) : (crossing W t j).Finite := by
  by_cases ht : t < 1
  · obtain ⟨d,hd,h⟩ := right_gap W (j+1) t ht
    refine (W.small d hd).subset ?_
    rintro x ⟨hx,ha,hb⟩
    have hi := h _ (Or.inr ⟨W.S x,by rw [W.grade]; omega,rfl⟩) hb
    change d ≤ W.u (W.S x) - W.u x
    linarith
  · refine Set.finite_empty.subset ?_
    rintro x ⟨_,_,hx⟩
    exact (ht (hx.trans (W.cap _))).elim


private theorem punctured_gap (j : ℤ) (t : ℝ) (ht : t < 1)
    (hn : t ∉ tail W (j+1)) :
    ∃ d : ℝ, 0 < d ∧ ∀ v ∈ tail W j, v ≠ t → d ≤ |v-t| := by
  have hup (x : X) (hx : j ≤ W.g x) (_ : W.u x ≠ t) : W.u (W.S x) ≠ t := by
    exact fun he ↦ hn (Or.inr ⟨W.S x,by rw [W.grade]; omega,he⟩)
  obtain ⟨r,hr,h⟩ := separation W j t ht (fun v ↦ v ≠ t) (fun _ ↦ id) hup
  refine ⟨min (1-t) r, lt_min (by linarith) hr, ?_⟩
  rintro v (rfl | ⟨x,hx,rfl⟩) hv
  · exact le_trans (min_le_left _ _) (le_abs_self _)
  · exact le_trans (min_le_right _ _) (h x hx hv)

private theorem high (j : ℤ) (x : X) : ∃ y, j ≤ W.g y := by
  suffices h : ∀ n : ℕ, ∃ y, W.g x + n = W.g y by
    obtain ⟨y,hy⟩ := h (j-W.g x).toNat
    exact ⟨y,by omega⟩
  intro n
  induction n with
  | zero => exact ⟨x,by simp⟩
  | succ _ ih =>
    obtain ⟨y,hy⟩ := ih
    exact ⟨W.S y,by rw [W.grade]; omega⟩

private theorem near (j : ℤ) (x : X) (d : ℝ) (hd : 0 < d) :
    ∃ y, j ≤ W.g y ∧ 1-d < W.u y := by
  obtain ⟨J,hJ⟩ := W.late (1-d) (by linarith)
  obtain ⟨y,hy⟩ := high W (max j J) x
  exact ⟨y,by omega,hJ y (by omega)⟩

theorem derivative (x0 : X) (hl : lifts W) (j : ℤ) (t : ℝ) :
    limitPoint (tail W j) t ↔ t ∈ tail W (j+1) := by
  constructor
  · intro ha
    by_cases ht : 1 < t
    · obtain ⟨v,hv,_,hh⟩ := ha (t-1) (by linarith)
      have hr : t-v < t-1 := (abs_sub_lt_iff.mp hh).2
      rcases hv with rfl | ⟨x,_,rfl⟩
      · linarith
      · linarith [W.cap x]
    by_contra hn
    have ht' : t < 1 := lt_of_le_of_ne (le_of_not_gt ht) (fun he ↦ hn (Or.inl he))
    obtain ⟨d,hd,hh⟩ := punctured_gap W j t ht' hn
    obtain ⟨v,hv,hne,hv'⟩ := ha d hd
    exact (not_lt_of_ge (hh v hv hne)) hv'
  · rintro (rfl | ⟨y,hy,rfl⟩) d hd
    · obtain ⟨x,hx,hu⟩ := near W j x0 d hd
      exact ⟨W.u x,Or.inr ⟨x,hx,rfl⟩,ne_of_lt (W.cap x),
        abs_sub_lt_iff.mpr ⟨by linarith [W.cap x],by linarith⟩⟩
    · obtain ⟨x,hs,hu⟩ := hl y d hd
      have hu' := W.up x
      have hg := W.grade x
      rw [hs] at hu' hg
      exact ⟨W.u x,Or.inr ⟨x,by omega,rfl⟩,ne_of_lt hu',
        abs_sub_lt_iff.mpr ⟨by linarith,by linarith⟩⟩

private theorem descend (hl : lifts W) (j : ℤ) (y : X) (hy : j ≤ W.g y)
    (d : ℝ) (hd : 0 < d) :
    ∃ x, W.g x = j ∧ W.u y - d < W.u x ∧ W.u x ≤ W.u y := by
  suffices h : ∀ n : ℕ, ∀ z, W.g z = j+n → ∀ e : ℝ, 0 < e →
      ∃ x, W.g x = j ∧ W.u z - e < W.u x ∧ W.u x ≤ W.u z from
    h (W.g y-j).toNat y (by omega) d hd
  intro n
  induction n with
  | zero =>
    intro z hg e he
    exact ⟨z,by omega,by linarith,le_rfl⟩
  | succ n ih =>
    intro z hg e he
    obtain ⟨w,hs,hu⟩ := hl z (e/2) (by linarith)
    have hw := W.grade w
    have hu' := W.up w
    rw [hs] at hw hu'
    obtain ⟨x,hx,ha,hb⟩ := ih w (by omega) (e/2) (by linarith)
    exact ⟨x,hx,by linarith,by linarith⟩

theorem slice_closure (x0 : X) (hl : lifts W) (j : ℤ) (t : ℝ) :
    adherent (slice W j) t ↔ t ∈ tail W j := by
  constructor
  · intro ha
    by_contra hn
    have h : limitPoint (tail W j) t := by
      intro d hd
      obtain ⟨v,⟨x,hx,rfl⟩,hv⟩ := ha d hd
      exact ⟨W.u x,Or.inr ⟨x,hx.ge,rfl⟩,fun he ↦ hn (Or.inr ⟨x,hx.ge,he⟩),hv⟩
    rcases (derivative W x0 hl j t).mp h with he | ⟨y,hy,he⟩
    · exact hn (Or.inl he)
    · exact hn (Or.inr ⟨y,by omega,he⟩)
  · rintro (rfl | ⟨y,hy,rfl⟩) d hd
    · obtain ⟨y,hy,hu⟩ := near W j x0 (d/2) (by linarith)
      obtain ⟨x,hx,ha,hb⟩ := descend W hl j y hy (d/2) (by linarith)
      exact ⟨W.u x,⟨x,hx,rfl⟩,abs_sub_lt_iff.mpr ⟨by linarith [W.cap y],by linarith⟩⟩
    · obtain ⟨x,hx,ha,hb⟩ := descend W hl j y hy d hd
      exact ⟨W.u x,⟨x,hx,rfl⟩,abs_sub_lt_iff.mpr ⟨by linarith,by linarith⟩⟩

theorem omega_intersection (j : ℤ) (t : ℝ) :
    (∀ n : ℕ, t ∈ tail W (j+n)) ↔ t = 1 := by
  constructor
  · intro h
    by_contra hn
    obtain ⟨x,_,he⟩ := (h 0).resolve_left hn
    obtain ⟨J,hJ⟩ := W.late t (he ▸ W.cap x)
    obtain ⟨y,hy,hy'⟩ := (h (J-j).toNat).resolve_left hn
    exact (ne_of_lt (hJ y (by omega))) hy'.symm
  · exact fun he _ ↦ Or.inl he

#print axioms right_gap
#print axioms well_ordered
#print axioms finite_cut
#print axioms derivative
#print axioms slice_closure
#print axioms omega_intersection
end GradedCut
