import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
Ordered leaves in COEFFICIENT.md.
One can use two integer exponents and a sign in an additive group of order
two as the alphabet. A repeated value in the list does
not require a separate noncollision hypothesis.
-/

namespace Packets

section Words
variable {G I A : Type*} [AddCommGroup G]

/-- Record a word up to a common shift, using a designated first slot. -/
def code (o : I) (x : I → G) : I → G := fun i => x i - x o

def join (x : A → I → G) (a b : A) (s t : G) : Sum I I → G :=
  Sum.elim (fun i => x a i + s) (fun i => x b i + t)

theorem split_code {x : A → I → G} {o : I}
    (inj : Function.Injective (fun a => code o (x a)))
    {a b c d : A} {s t u v : G}
    (h : code (.inl o) (join x a b s t) = code (.inl o) (join x c d u v)) :
    a = c ∧ b = d ∧ t-s = v-u := by
  have l (i : I) := congrFun h (.inl i)
  have r (i : I) := congrFun h (.inr i)
  simp only [code,join,Sum.elim_inl,Sum.elim_inr,add_sub_add_right_eq_sub] at l r
  have ac : a = c := inj (funext l)
  have bd : b = d := by
    apply inj
    funext i
    have e := congrArg₂ (fun y z : G => y - z) (r i) (r o)
    simpa only [sub_sub_sub_cancel_right,add_sub_add_right_eq_sub,code] using e
  subst c
  subst d
  refine ⟨rfl,rfl,?_⟩
  have e := r o
  rw [add_sub_add_comm,add_sub_add_comm (x b o) v] at e
  exact add_left_cancel e

/-- Within a fixed child class, the shift on the first parent fixes
the entire pair once the wrap tags are given. -/
theorem multiplicity {x : A → I → G} {o : I}
    (inj : Function.Injective (fun a => code o (x a)))
    (s : Finset (A × A × G × G)) (S : Finset G) (w : Sum I I → G)
    (hs : ∀ p ∈ s, p.2.2.1 ∈ S)
    (hw : ∀ p ∈ s, code (.inl o) (join x p.1 p.2.1 p.2.2.1 p.2.2.2) = w) :
    s.card ≤ S.card := by
  refine Finset.card_le_card_of_injOn (fun p => p.2.2.1) hs ?_
  rintro ⟨a,b,t,u⟩ ha ⟨c,d,v,z⟩ hb (h : t = v)
  obtain ⟨rfl,rfl,e⟩ := split_code inj ((hw _ ha).trans (hw _ hb).symm)
  change u-t = z-v at e
  subst v
  have hu : u = z := sub_left_injective e
  rw [hu]

/-- Normalizing by the first test makes the translated second word
plus its common shift recoverable from the integer list. -/
theorem lift_unique {x : A → I → G} {o : I}
    (inj : Function.Injective (fun a => code o (x a)))
    {a b : A} {s t : G} (h : ∀ i, x a i + s = x b i + t) :
    a = b ∧ s = t := by
  have ab : a = b := by
    apply inj
    funext i
    have e := congrArg₂ (fun y z : G => y - z) (h i) (h o)
    simpa only [add_sub_add_right_eq_sub,code] using e
  subst b
  exact ⟨rfl,add_left_cancel (h o)⟩
end Words

/-- The full group costs at most 23 in the inverse exponent.
Here q is the power of two used to normalize the final bounds. -/
theorem inverse_cost (k d K D q p : ℝ)
    (hD : 0 < D) (hd : 0 < d) (hq : 0 < q) (hp : 0 ≤ p)
    (hk : 23*d ≤ k) (h : k*p ≤ d*d)
    (hl : q*(k-22*d) ≤ K) (hu : D ≤ q*(d+p)) :
    k/d - 23 ≤ K/D := by
  rw [sub_le_iff_le_add,div_le_iff₀ hd]
  field_simp
  have h1 := mul_le_mul_of_nonneg_left hu (by linarith : 0 ≤ k-23*d)
  have h2 := mul_le_mul_of_nonneg_right hl hd.le
  have h3 := mul_le_mul_of_nonneg_left h hq.le
  have h4 : 0 ≤ q*d*p := by positivity
  linarith

#print axioms split_code
#print axioms multiplicity
#print axioms lift_unique
#print axioms inverse_cost
end Packets
