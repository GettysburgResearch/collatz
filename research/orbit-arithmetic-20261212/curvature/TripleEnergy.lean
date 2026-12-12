import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-!
A Fourier-free lower bound for the probability of a three-sum collision.
The reference density is invariant under symmetries acting transitively on its support.
No independence between the coordinates of the competing density is assumed.
-/
namespace CollatzEnergy

open Finset
noncomputable section
variable {G : Type*} [AddCommGroup G] [Fintype G]

def conv (p f : G → ℝ) (x : G) : ℝ := ∑ y, p y * f (x-y)
def back (p f : G → ℝ) (x : G) : ℝ := ∑ y, p y * f (x+y)
def dot (p f : G → ℝ) : ℝ := ∑ x, p x * f x
def energy (p q r : G → ℝ) : ℝ := dot (conv p (conv q r)) (conv p (conv q r))
def phi (u : G → ℝ) := back u (back u (conv u (conv u u)))

theorem swap (p f : G → ℝ) : conv p f = conv f p := by
  funext x
  apply Fintype.sum_equiv (Equiv.subLeft x)
  intro y
  change p y * f (x-y) = f (x-y) * p (x-(x-y))
  rw [sub_sub_cancel, mul_comm]

theorem commute (p q f : G → ℝ) :
    conv p (conv q f) = conv q (conv p f) := by
  funext x
  simp only [conv, mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  rw [show x - j - i = x - i - j by abel]
  ring

theorem commute_back (p q f : G → ℝ) :
    back p (conv q f) = conv q (back p f) := by
  funext x
  simp only [back, conv, mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  rw [show x + j - i = x - i + j by abel]
  ring

theorem adjoint (p f g : G → ℝ) :
    dot (conv p f) g = dot f (back p g) := by
  simp only [dot, conv, back, sum_mul, mul_sum]
  rw [sum_comm, sum_comm (f := fun x y => f x * (p y * g (x+y)))]
  apply sum_congr rfl
  intro i _
  apply Fintype.sum_equiv (Equiv.subRight i)
  intro j
  change p i * f (j-i) * g j = f (j-i) * (p i * g (j-i+i))
  rw [sub_add_cancel]
  ring

omit [AddCommGroup G] in
theorem symmetry (f g : G → ℝ) : dot f g = dot g f := by
  unfold dot
  simp_rw [mul_comm (f _) (g _)]

theorem mixed (p q r : G → ℝ) :
    dot (back p (conv p r)) (back q (conv q r)) = energy p q r := by
  rw [← adjoint, ← commute_back, commute q p, symmetry, ← adjoint]
  rfl

omit [AddCommGroup G] in
theorem two_dot (f g : G → ℝ) :
    2 * dot f g ≤ dot f f + dot g g := by
  unfold dot
  rw [mul_sum, ← sum_add_distrib]
  apply sum_le_sum
  intro i _
  nlinarith [sq_nonneg (f i - g i)]

theorem energy_convex (p q r : G → ℝ) :
    2 * energy p q r ≤ energy p p r + energy q q r := by
  rw [← mixed, ← mixed, ← mixed]
  exact two_dot _ _

theorem phase (u f : G → ℝ)
    (flat : dot f (phi u) = dot u (phi u)) :
    energy u u u ≤ energy f f f := by
  have h1 : energy u u u ≤ energy u u f := by
    have h := two_dot (conv u (conv u f)) (conv u (conv u u))
    have he : dot (conv u (conv u f)) (conv u (conv u u)) =
        dot (conv u (conv u u)) (conv u (conv u u)) := by
      rw [adjoint, adjoint, adjoint, adjoint]
      exact flat
    rw [he] at h
    unfold energy
    linarith
  have h2 := energy_convex u f u
  have h3 := energy_convex u f f
  unfold energy at *
  rw [swap f u] at h2
  rw [commute u f f] at h3
  linarith

theorem preserve_conv (e : Equiv.Perm G)
    (add : ∀ x y, e (x+y) = e x + e y)
    (p f : G → ℝ) (hp : ∀ x, p (e x) = p x) (hf : ∀ x, f (e x) = f x) :
    ∀ x, conv p f (e x) = conv p f x := by
  intro x
  symm
  apply Fintype.sum_equiv e
  intro y
  have hs : e x - e y = e (x-y) := by
    apply sub_eq_iff_eq_add.mpr
    rw [← add, sub_add_cancel]
  rw [hp, hs, hf]

theorem preserve_back (e : Equiv.Perm G)
    (add : ∀ x y, e (x+y) = e x + e y)
    (p f : G → ℝ) (hp : ∀ x, p (e x) = p x) (hf : ∀ x, f (e x) = f x) :
    ∀ x, back p f (e x) = back p f x := by
  intro x
  symm
  apply Fintype.sum_equiv e
  intro y
  rw [hp, ← add, hf]

theorem minimum (u f : G → ℝ) (sameMass : ∑ x, f x = ∑ x, u x)
    (subset : ∀ x, u x = 0 → f x = 0)
    (origin : G)
    (transitive : ∀ x, u x ≠ 0 → ∃ e : Equiv.Perm G,
      (∀ i j, e (i+j) = e i + e j) ∧ (∀ i, u (e i) = u i) ∧ e origin = x) :
    energy u u u ≤ energy f f f := by
  apply phase
  have inv (x : G) (hx : u x ≠ 0) : phi u x = phi u origin := by
    obtain ⟨e, add, hu, he⟩ := transitive x hx
    rw [← he]
    exact preserve_back e add _ _ hu (preserve_back e add _ _ hu
      (preserve_conv e add _ _ hu (preserve_conv e add _ _ hu hu))) origin
  have const (g : G → ℝ) (hg : ∀ x, u x = 0 → g x = 0) :
      dot g (phi u) = (∑ x, g x) * phi u origin := by
    unfold dot
    rw [sum_mul]
    apply sum_congr rfl
    intro x _
    by_cases hx : u x = 0
    · rw [hg x hx, zero_mul, zero_mul]
    · rw [inv x hx]
  rw [const _ subset, const u (fun _ h => h), sameMass]

end

def triple (D : List ℕ) : List ℕ :=
  D.flatMap fun i => D.flatMap fun j => D.map fun k => i+j+k

def collisions (D : List ℕ) : ℕ :=
  ((triple D).flatMap fun x => (triple D).filter (· == x)).length

set_option maxRecDepth 6000 in
set_option maxHeartbeats 800000 in
theorem letter_counts : collisions [0,1] = 20 ∧ collisions [0,2,5] = 93 := by
  decide +kernel

theorem bounds :
    2^1584962 < (3:ℕ)^1000000 ∧ (3:ℕ)^1000000 < 2^1584963 ∧
    (16:ℕ)^1000000 < 5^1000000 * 3^1058746 ∧
    (243:ℕ)^1000000 < 31^1000000 * 3^1874251 ∧
    169926 * 1058746 + 415038 * 1874251 < 9578 * 100000000 := by
  decide +kernel

#print axioms minimum
#print axioms letter_counts
#print axioms bounds
end CollatzEnergy
