import Mathlib.Basic.Real.Basic
import Mathlib.Dynamics.FixedPoints.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
The delay cut for first-arrival paths.
The high-path bound, finite delay check and small-terminal checks are hypotheses.
-/

namespace DelayCut

def T (x : ℕ) := if x%2 = 0 then x/2 else (3*x+1)/2

def First (x h : ℕ) : Prop := T^[h] x = 1 ∧ ∀ i < h, T^[i] x ≠ 1

def Apart (x n : ℕ) : Prop := ∀ i j, i < j → j < n → T^[i] x ≠ T^[j] x

def Above (F x : ℕ) : Prop := ∀ y k : ℕ, 0 < y → T^[k] y = x → F ≤ y

def Delay (F d : ℕ) : Prop := ∀ y, 0 < y → y < F → ∃ h ≤ d, T^[h] y = 1

lemma later_one (k : ℕ) : T^[k] 1 = 1 ∨ T^[k] 1 = 2 := by
  induction k with
  | zero => exact .inl rfl
  | succ k ih =>
      rw [Function.iterate_succ_apply']
      rcases ih with h | h <;> rw [h] <;> decide

lemma first_shift {x h : ℕ} (arr : First x h) {t : ℕ} (ht : t ≤ h) :
    First (T^[t] x) (h-t) := by
  constructor
  · rw [← Function.iterate_add_apply, Nat.sub_add_cancel ht]
    exact arr.1
  · intro j hj
    rw [← Function.iterate_add_apply]
    exact arr.2 _ (by omega)

lemma apart {x h : ℕ} (arr : First x h) : Apart x h := by
  intro i j ij jh eq
  have endAtJ := (first_shift arr (Nat.le_of_lt jh)).1
  rw [← eq, ← Function.iterate_add_apply] at endAtJ
  exact arr.2 _ (by omega) endAtJ

lemma above {F d x h : ℕ} (del : Delay F d) (pos : 0 < d) (arr : First x h)
    (hd : d < h) : Above F x := by
  intro y k hy eq
  by_contra bad
  obtain ⟨j,hj,jy⟩ := del y hy (by omega)
  by_cases hkj : k ≤ j
  · have he : T^[j-k] x = 1 := by
      rw [← eq, ← Function.iterate_add_apply, Nat.sub_add_cancel hkj]
      exact jy
    exact arr.2 _ (by omega) he
  · have hlag : T^[k-j] 1 = x := by
      rw [← jy, ← Function.iterate_add_apply, Nat.sub_add_cancel (by omega : j ≤ k)]
      exact eq
    rcases later_one (k-j) with hz | hz
    · exact arr.2 0 (by omega) (hlag.symm.trans hz)
    · have hx := hlag.symm.trans hz
      exact arr.2 1 (by omega) (by rw [hx]; rfl)

lemma positive {x h : ℕ} (arr : First x h) : 0 < x := by
  have z : ∀ j : ℕ, T^[j] 0 = 0 := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih => rw [Function.iterate_succ_apply',ih]; rfl
  by_contra bad
  have endAt := arr.1
  rw [show x = 0 by omega, z] at endAt
  omega

noncomputable def mass (f : ℕ → ℝ) (x n : ℕ) := ∑ i ∈ Finset.range n, f (T^[i] x)

lemma mass_split (f : ℕ → ℝ) (x a b : ℕ) :
    mass f x (a+b) = mass f x a + mass f (T^[a] x) b := by
  simp only [mass, Finset.sum_range_add]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  rw [Nat.add_comm, Function.iterate_add_apply]


/-- A multiple of three cannot follow an odd step. -/
lemma nonunit_predecessor {x : ℕ} (h : 3 ∣ T x) : 3 ∣ x ∧ x % 2 = 0 := by
  unfold T at h
  split at h <;> omega

/-- If the first small suffix starts at a nonunit, all earlier costs vanish. -/
lemma prefix_zero_of_nonunit (f : ℕ → ℝ)
    (ev : ∀ y, y%2=0 → f y = 0) {x c : ℕ} (h : 3 ∣ T^[c] x) :
    mass f x c = 0 := by
  induction c with
  | zero => simp [mass]
  | succ c ih =>
      rw [Function.iterate_succ_apply'] at h
      have h' := nonunit_predecessor h
      rw [mass_split, ih h'.1]
      simp [mass, ev _ h'.2]

/-- The high-part estimate needs one finite simple path with all its ancestors high.
The other bounds only concern starts below `N` and single costs above `N`. -/
theorem first_bound (F d N : ℕ) (hd : 0 < d) (hN : 1 < N)
    (f : ℕ → ℝ) (ev : ∀ y, y%2=0 → f y = 0) (H K R U : ℝ) (hK : 0 ≤ K)
    (del : Delay F d)
    (high : ∀ y n, 0 < y → Apart y n → (∀ i < n, Above F (T^[i] y)) → mass f y n ≤ H)
    (large : ∀ y ≥ N, f y ≤ K)
    (small : ∀ y < N, ∀ h, First y h → mass f y h ≤ R)
    (unit : ∀ y < N, ¬ 3 ∣ y → ∀ h, First y h → mass f y h ≤ U)
    {x h : ℕ} (arr : First x h) :
    mass f x h ≤ max R (H + d • K + U) := by
  let a := h-d
  have ha : a ≤ h := Nat.sub_le _ _
  have hh : mass f x a ≤ H := by
    apply high x a (positive arr)
    · intro i j ij ja
      exact apart arr i j ij (by omega)
    · intro i hi
      exact above del hd (first_shift arr (by omega : i ≤ h)) (by unfold a at hi; omega)
  let y := T^[a] x
  have tail : First y (h-a) := first_shift arr ha
  have ex : ∃ i, T^[i] y < N := ⟨h-a, by rw [tail.1]; exact hN⟩
  let b := Nat.find ex
  have hb : b ≤ h-a := Nat.find_min' ex (by rw [tail.1]; exact hN)
  have bsmall : T^[b] y < N := Nat.find_spec ex
  have mid : mass f y b ≤ d • K := by
    have le : mass f y b ≤ b • K := by
      unfold mass
      simpa only [Finset.card_range] using
        (Finset.sum_le_card_nsmul (Finset.range b) (fun i ↦ f (T^[i] y)) K
          (fun i hi ↦ large _ (Nat.le_of_not_gt (Nat.find_min ex (Finset.mem_range.mp hi)))))
    exact le.trans (nsmul_le_nsmul_left hK (by unfold a at hb; omega : b ≤ d))
  by_cases hu : 3 ∣ T^[b] y
  · have hs : 3 ∣ T^[a+b] x := by
      rw [Nat.add_comm, Function.iterate_add_apply]
      exact hu
    have hzero := prefix_zero_of_nonunit f ev hs
    rw [mass_split] at hzero
    have fin := small _ bsmall _ (first_shift tail hb)
    calc
      mass f x h = mass f x a + mass f y (h-a) := by
        rw [← mass_split f x a (h-a), Nat.add_sub_of_le ha]
      _ = (mass f x a + mass f y b) + mass f (T^[b] y) (h-a-b) := by
        rw [add_assoc, ← mass_split f y b (h-a-b), Nat.add_sub_of_le hb]
      _ = mass f (T^[b] y) (h-a-b) := by
        change mass f x a + mass f y b = 0 at hzero
        rw [hzero, zero_add]
      _ ≤ _ := fin.trans (le_max_left _ _)
  have fin := unit _ bsmall hu _ (first_shift tail hb)
  calc
    mass f x h = mass f x a + mass f y (h-a) := by
      rw [← mass_split f x a (h-a), Nat.add_sub_of_le ha]
    _ = mass f x a + (mass f y b + mass f (T^[b] y) (h-a-b)) := by
      rw [← mass_split f y b (h-a-b), Nat.add_sub_of_le hb]
    _ ≤ H + (d • K + U) := add_le_add hh (add_le_add mid fin)
    _ = H + d • K + U := (add_assoc _ _ _).symm
    _ ≤ _ := le_max_right _ _

end DelayCut

#print axioms DelayCut.first_bound
