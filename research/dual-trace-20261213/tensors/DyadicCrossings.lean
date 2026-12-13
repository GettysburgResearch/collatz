import Std

/-! Finite kernels for DYADIC_CROSSINGS.md. The local limit,
occupation bounds and passage to the stationary trace are written arguments. -/
namespace DyadicCrossings

def survive (u v : Rat) : Rat := u / v

def cost (u v : Rat) : Rat := survive u v / (3*v+1)

/-- The first component follows the linear part of a word and the second
follows the affine map. No parity test occurs in this fair walk. -/
def fair : Nat → (Rat → Rat → Rat) → Rat → Rat → Rat
  | 0, f, u, v => f u v
  | n+1, f, u, v =>
    (fair n f (u/2) (v/2) + fair n f (3*u/2) ((3*v+1)/2)) / 2

theorem halves (u v : Rat) (hv : 0 < v) :
    survive (u/2) (v/2) = survive u v := by
  unfold survive
  have h1 : v ≠ 0 := by grind
  have h2 : v/2 ≠ 0 := by grind
  grind

theorem ones (u v : Rat) (hv : 0 < v) :
    survive (3*u/2) ((3*v+1)/2) + cost u v = survive u v := by
  unfold cost survive
  have h1 : v ≠ 0 := by grind
  have h2 : (3*v+1)/2 ≠ 0 := by grind
  have h3 : 3*v+1 ≠ 0 := by grind
  grind

theorem fair_step (u v : Rat) (hv : 0 < v) (n : Nat) :
    fair (n+1) survive u v + fair n cost u v / 2 =
      fair n survive u v := by
  induction n generalizing u v with
  | zero =>
    simp only [fair]
    have := halves u v hv
    have := ones u v hv
    grind
  | succ n ih =>
    have e₀ := ih (u/2) (v/2) (by grind)
    have e₁ := ih (3*u/2) ((3*v+1)/2) (by grind)
    simp only [fair] at e₀ e₁ ⊢
    grind

def total (u v : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => total u v n + fair n cost u v / 2

theorem telescope (u v : Rat) (hv : 0 < v) (n : Nat) :
    total u v n + fair n survive u v = survive u v := by
  induction n with
  | zero => simp [total, fair, Rat.zero_add]
  | succ n ih =>
    have := fair_step u v hv n
    rw [total]
    grind

/-- Last departure below the lower level and first arrival at the
upper level. A descending crossing uses the negative height function. -/
theorem crossing (x : Nat → Rat) (lo hi : Rat) (hlt : lo < hi)
    (init : x 0 ≤ lo) (n : Nat) (fin : hi ≤ x n) :
    ∃ i j, i < j ∧ j ≤ n ∧ x i ≤ lo ∧ hi ≤ x j ∧
      (∀ t, i < t → t < j → lo < x t ∧ x t < hi) := by
  have first : ∀ m : Nat, (∃ t, t ≤ m ∧ hi ≤ x t) →
      ∃ j, j ≤ m ∧ hi ≤ x j ∧ (∀ t, t < j → x t < hi) := by
    intro m
    induction m with
    | zero =>
      rintro ⟨t, ht, hx⟩
      exact ⟨t, ht, hx, by omega⟩
    | succ m ih =>
      intro hg
      by_cases h : ∃ t, t ≤ m ∧ hi ≤ x t
      · obtain ⟨j, hj, h₂, h₃⟩ := ih h
        exact ⟨j, by omega, h₂, h₃⟩
      obtain ⟨t, ht, hx⟩ := hg
      refine ⟨t, ht, hx, ?_⟩
      intro u hu
      have hu' : ¬ hi ≤ x u := fun h' => h ⟨u, by omega, h'⟩
      grind
  have last : ∀ m : Nat, ∃ i, i ≤ m ∧ x i ≤ lo ∧
      (∀ t, i < t → t ≤ m → lo < x t) := by
    intro m
    induction m with
    | zero => exact ⟨0, by omega, init, by omega⟩
    | succ m ih =>
      by_cases h : x (m+1) ≤ lo
      · exact ⟨m+1, by omega, h, by omega⟩
      obtain ⟨i, hi', hxi, hall⟩ := ih
      refine ⟨i, by omega, hxi, ?_⟩
      intro t ht ht'
      by_cases he : t = m+1
      · grind
      exact hall t ht (by omega)
  obtain ⟨j, hj, hxj, h₁⟩ := first n ⟨n, by omega, fin⟩
  obtain ⟨i, hi', hxi, h₂⟩ := last j
  have hij : i ≠ j := by grind
  exact ⟨i, j, by omega, hj, hxi, hxj,
    fun t h h' => ⟨h₂ t h (by omega), h₁ t h'⟩⟩

/-- Rational-height version of the length inequality. -/
theorem span (x : Nat → Rat) (cap : Rat)
    (inc : ∀ n, x (n+1) ≤ x n + cap) (i m : Nat) :
    x (i+m) - x i ≤ (m : Rat)*cap := by
  induction m with
  | zero => simp only [Nat.add_zero]; grind
  | succ m ih =>
    have := inc (i+m)
    rw [← Nat.add_assoc]
    grind

#print axioms halves
#print axioms ones
#print axioms fair_step
#print axioms telescope
#print axioms crossing
#print axioms span
end DyadicCrossings
