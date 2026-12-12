import Charge

/-!
# Visiting a fixed target gives positive density

The input counts ordinary positive starts through m that reach one
specified odd integer prime to three within m shortcut steps. The
time bound serves only to keep these counts finite tests.
-/
noncomputable section
namespace Visits
open OrdinaryWindow OrdinaryCharge Finset
open scoped Classical

def reach (m y : ℕ) : Set ℕ := {x | ∃ i ≤ m, run i x = y}

def FloorInput : Prop :=
  ∀ y : ℕ, y%2 = 1 → y%3 ≠ 0 → ∃ d : ℝ, 0 < d ∧ ∃ K : ℕ,
    ∀ m : ℕ, K ≤ m → d * m ≤ count (reach m y) m

lemma odd_part {A : Set ℕ} (h : invariant A) (x : ℕ) (hp : 0 < x) (hx : x ∈ A) :
    ∃ y ∈ A, y%2 = 1 ∧ (x%3 ≠ 0 → y%3 ≠ 0) := by
  induction x using Nat.strong_induction_on with
  | ind x ih =>
    by_cases h₁ : x%2 = 0
    · have he := (h x hp).mp hx
      rw [step,ite_eq_left h₁] at he
      obtain ⟨y,hy,ho,hg⟩ := ih (x/2) (by omega) (by omega) he
      exact ⟨y,hy,ho,fun hr => hg (by omega)⟩
    · exact ⟨x,hx,by omega,id⟩

lemma odd_unit {A : Set ℕ} (h : invariant A) (x : ℕ) (hp : 0 < x) (hx : x ∈ A) :
    ∃ y ∈ A, y%2 = 1 ∧ y%3 ≠ 0 := by
  obtain ⟨z,hz,ho,_⟩ := odd_part h x hp hx
  have he := (h z (by omega)).mp hz
  rw [step,ite_eq_right (show z%2 ≠ 0 by omega)] at he
  obtain ⟨y,hy,hy',hg⟩ := odd_part h _ (by omega : 0 < 3*(z/2)+2) he
  exact ⟨y,hy,hy',hg (by omega)⟩

theorem density (p : FloorInput) : DensityInput := by
  rintro A ⟨x,hx,hp⟩ h
  obtain ⟨y,hy,ho,hr⟩ := odd_unit h x hp hx
  obtain ⟨d,hd,K,hK⟩ := p y ho hr
  refine ⟨d,hd,K,fun m hm => (hK m hm).trans ?_⟩
  apply sum_le_sum
  intro z hz
  have hp' : 0 < z := (mem_Icc.mp hz).1
  unfold OrdinaryCharge.unit
  split
  · rename_i hmem
    obtain ⟨i,_,hi⟩ := hmem
    have hza := (restrict_class A h i z hp').mpr (hi.symm ▸ hy)
    rw [ite_eq_left hza]
  · split <;> norm_num

end Visits

#print axioms Visits.odd_unit
#print axioms Visits.density

