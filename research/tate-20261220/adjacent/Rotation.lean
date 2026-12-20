import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! A finite rotation estimate. The four-link comparison is for a
    label of the landing and any budget-dependent loss dominating a
    change of label. No asymptotic or stochastic input appears here. -/
namespace AdjacentRotation
open Finset

def grid (D : ℕ) : Finset ℕ :=
  (range (2*D)).filter (fun a => a % 2 = 1 ∧ a % 3 ≠ 0)

def rot (D a : ℕ) : ℕ := (4*a+D) % (2*D)

theorem wrap {D a : ℕ} (hd : 0 < D) (ha : a < 2*D) :
    ∃ r : ℕ, r ≤ 4 ∧ 4*a+D = rot D a + 2*D*r := by
  refine ⟨(4*a+D)/(2*D), ?_, (Nat.mod_add_div _ _).symm⟩
  rw [Nat.le_iff_lt_add_one, Nat.div_lt_iff_lt_mul (by omega)]
  omega

theorem properties {D a : ℕ} (hd : D % 2 = 1) (ht : D % 3 = 0) (ha : a ∈ grid D) :
    rot D a ∈ grid D ∧ (rot D a < 2*D) ∧
    (rot D a = 4*a+D ∨ rot D a + 2*D = 4*a+D ∨
     rot D a + 4*D = 4*a+D ∨ rot D a + 6*D = 4*a+D ∨ rot D a + 8*D = 4*a+D) := by
  simp only [grid, mem_filter, mem_range] at *
  have hlt : rot D a < 2*D := Nat.mod_lt _ (by omega)
  obtain ⟨r, hr, e⟩ := wrap (by omega) ha.1
  have hcases : r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 := by omega
  rcases hcases with h|h|h|h|h <;> subst r <;> omega

theorem rotSum {D : ℕ} (hd : D % 2 = 1) (ht : D % 3 = 0) (g : ℕ → ℕ) :
    (∑ a ∈ grid D, g (rot D a)) = ∑ a ∈ grid D, g a := by
  have hI : Set.InjOn (rot D) ↑(grid D) := by
    intro a ha b hb e
    have ea := (properties hd ht ha).2.2
    have eb := (properties hd ht hb).2.2
    change a ∈ grid D at ha
    change b ∈ grid D at hb
    simp only [grid, mem_filter, mem_range] at ha hb
    omega
  have h : (grid D).image (rot D) = grid D := by
    apply eq_of_subset_of_card_le
    · intro b hb
      obtain ⟨a, ha, rfl⟩ := mem_image.mp hb
      exact (properties hd ht ha).1
    · rw [card_image_of_injOn hI]
  exact (sum_image (f := g) hI).symm.trans (congrArg (fun s => ∑ a ∈ s, g a) h)

variable {α : Type} [DecidableEq α]
def diff (x y : α) : ℕ := if x=y then 0 else 1

theorem tri (x y z : α) : diff x z ≤ diff x y + diff y z := by
  by_cases h : x=y
  · subst x; simp [diff]
  · simp [diff, h]; split <;> omega

def charge (D : ℕ) (bad : ℕ → ℕ) (a : ℕ) : ℕ :=
  bad a + bad (a+2*D) + bad (a+4*D) + bad (a+6*D)

theorem link {D : ℕ} (hd : D % 2 = 1) (ht : D % 3 = 0)
    (f : ℕ → α) (bad : ℕ → ℕ)
    (lift : ∀ a ∈ grid D, f (4*a+D) = f a)
    (dom : ∀ a : ℕ, a < 8*D → a%2 = 1 → a%3 ≠ 0 →
      diff (f a) (f (a+2*D)) ≤ bad a)
    (a : ℕ) (ha : a ∈ grid D) :
    diff (f a) (f (rot D a)) ≤ charge D bad (rot D a) := by
  let b := rot D a
  have hb : b ∈ grid D := (properties hd ht ha).1
  simp only [grid, mem_filter, mem_range] at hb
  have e₀ := dom b (by omega) (by omega) (by omega)
  have e₁ := dom (b+2*D) (by omega) (by omega) (by omega)
  have e₂ := dom (b+4*D) (by omega) (by omega) (by omega)
  have e₃ := dom (b+6*D) (by omega) (by omega) (by omega)
  rw [show b+2*D+2*D=b+4*D by omega] at e₁
  rw [show b+4*D+2*D=b+6*D by omega] at e₂
  rw [show b+6*D+2*D=b+8*D by omega] at e₃
  change diff (f a) (f b) ≤ charge D bad b
  rw [← lift a ha, show diff (f (4*a+D)) (f b) = diff (f b) (f (4*a+D)) by
    simp [diff, eq_comm]]
  unfold charge
  have z₀ : diff (f b) (f b) = 0 := by simp [diff]
  have z₁ := tri (f b) (f (b+2*D)) (f (b+4*D))
  have z₂ := tri (f b) (f (b+4*D)) (f (b+6*D))
  have z₃ := tri (f b) (f (b+6*D)) (f (b+8*D))
  have casesB : b = 4*a+D ∨ b + 2*D = 4*a+D ∨ b + 4*D = 4*a+D ∨ b + 6*D = 4*a+D ∨ b + 8*D = 4*a+D := (properties hd ht ha).2.2
  rcases casesB with h|h|h|h|h <;>
    rw [← h] <;> omega

private theorem sumMono (s : Finset ℕ) (f g : ℕ → ℕ)
    (h : ∀ a ∈ s, f a ≤ g a) : (∑ a ∈ s, f a) ≤ ∑ a ∈ s, g a := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert x s hx ih =>
    rw [sum_insert hx, sum_insert hx]
    exact Nat.add_le_add (h x (mem_insert_self x s))
      (ih (fun a ha => h a (mem_insert_of_mem ha)))

theorem rotation {D : ℕ} (hd : D % 2 = 1) (ht : D % 3 = 0)
    (f : ℕ → α) (bad : ℕ → ℕ)
    (lift : ∀ a ∈ grid D, f (4*a+D) = f a)
    (dom : ∀ a : ℕ, a < 8*D → a%2 = 1 → a%3 ≠ 0 →
      diff (f a) (f (a+2*D)) ≤ bad a) (j : ℕ) :
    (∑ a ∈ grid D, diff (f a) (f ((rot D)^[j] a))) ≤
      j * ∑ a ∈ grid D, charge D bad a := by
  induction j with
  | zero => simp [diff]
  | succ j ih =>
    let g := fun a => diff (f a) (f ((rot D)^[j] a))
    have h := sumMono (grid D) (fun a => diff (f a) (f ((rot D)^[j+1] a)))
      (fun a => charge D bad (rot D a) + g (rot D a)) (by
        intro a ha
        change diff (f a) (f ((rot D)^[j.succ] a)) ≤ charge D bad (rot D a) + g (rot D a)
        rw [Function.iterate_succ_apply]
        exact (tri _ (f (rot D a)) _).trans (Nat.add_le_add_right
          (link hd ht f bad lift dom a ha) _))
    rw [sum_add_distrib, rotSum hd ht (charge D bad), rotSum hd ht g] at h
    rw [Nat.succ_mul, Nat.add_comm (j * _)]
    exact h.trans (Nat.add_le_add_left ih _)

#print axioms rotation
end AdjacentRotation

namespace AdjacentRotation
open Finset

def strip (a : ℕ) : ℕ :=
  if h : a = 0 then 0
  else if a % 2 = 0 then strip (a / 2) else a
termination_by a
decreasing_by omega

theorem strip_twice (a : ℕ) : strip (2*a) = strip a := by
  by_cases h : a = 0
  · simp [h]
  rw [strip.eq_def]
  rw [dif_neg (show 2*a ≠ 0 by omega), if_pos (by omega)]
  rw [show 2*a/2 = a by omega]

def land : ℕ → ℕ → ℕ
  | 0, a => a
  | n+1, a => land n (strip (a + 3^n))

def step (a : ℕ) : ℕ := strip (3*a+1)

theorem lift_lands (n a : ℕ) :
    land (n+1) (4*a + 3^(n+1)) = land (n+1) a := by
  rw [land, land, pow_succ]
  rw [show 4*a + 3^n*3 + 3^n = 2*(2*(a+3^n)) by omega, strip_twice, strip_twice]

def meets (k a b : ℕ) : Prop := ∃ i ≤ k, ∃ j ≤ k, step^[i] a = step^[j] b

open Classical in
noncomputable def missed (d k a : ℕ) : ℕ :=
  if meets k (land d a) (land d (a+2*3^d)) then 0 else 1

variable {α : Type} [DecidableEq α]
omit [DecidableEq α] in
theorem label_iter (f : ℕ → α) (inv : ∀ y, f (step y) = f y) (i y : ℕ) :
    f (step^[i] y) = f y := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [Function.iterate_succ_apply', inv, ih]

theorem odd_power (n : ℕ) : 3^n % 2 = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ]; omega

theorem adjacent_bound (n k j : ℕ)
    (f : ℕ → α) (inv : ∀ y, f (step y) = f y) :
    let d := n+1
    let D := 3^d
    (∑ a ∈ grid D, diff (f (land d a)) (f (land d ((rot D)^[j] a)))) ≤
      j * ∑ a ∈ grid D, charge D (missed d k) a := by
  intro d D
  have ht : D % 3 = 0 := by unfold D d; rw [pow_succ]; omega
  refine rotation (odd_power d) ht (fun x => f (land d x)) (missed d k) ?_ ?_ j
  · intro a _
    exact congrArg f (lift_lands n a)
  · intro a _ _ _
    unfold missed
    split
    · next he =>
      obtain ⟨i, _, l, _, eq⟩ := he
      have h := congrArg f eq
      rw [label_iter f inv, label_iter f inv] at h
      change diff (f (land d a)) (f (land d (a+2*3^d))) ≤ 0
      simp [diff, h]
    · unfold diff; split <;> omega

#print axioms adjacent_bound
end AdjacentRotation
