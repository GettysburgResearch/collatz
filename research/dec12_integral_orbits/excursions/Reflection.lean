import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
The reverse-width calculation of DRAWDOWN. The lower level has
been translated to zero. Increments and the threshold are integers,
which also permits any rational data after a common scaling.
-/
namespace Drawdown

/-- Run the buffer from the head of the list. Count all upper overflow. -/
def spill (H : ℤ) : ℤ → List ℤ → ℤ
  | _, [] => 0
  | w, v::vs => max 0 (w+v-H) + spill H (min H (max 0 (w+v))) vs

/-- An open interval pays no new fee. A skip closes it. A true
entry flag at the initial date supplies a free first interval if
it starts immediately. -/
inductive Pay (H : ℤ) : Bool → List ℤ → ℤ → Prop where
  | stop (p) : Pay H p [] 0
  | skip {xs v t} (p) (h : Pay H false xs t) : Pay H p (v::xs) t
  | start {xs v t} (h : Pay H true xs t) : Pay H false (v::xs) (t+v-H)
  | more {xs v t} (h : Pay H true xs t) : Pay H true (v::xs) (t+v)

def opt (H : ℤ) : List ℤ → ℤ × ℤ
  | [] => (0,0)
  | v::vs =>
    let a := opt H vs
    (max a.1 (a.2+v-H), max a.1 (a.2+v))

variable {H w v : ℤ} {xs : List ℤ}

theorem cap (h : 0 ≤ H) (xs : List ℤ) :
    (opt H xs).1 ≤ (opt H xs).2 ∧ (opt H xs).2 ≤ (opt H xs).1 + H := by
  cases xs <;> simp only [opt] <;> omega

theorem upper {p t} (word : Pay H p xs t) :
    t ≤ if p then (opt H xs).2 else (opt H xs).1 := by
  induction word with
  | stop p => cases p <;> simp [opt]
  | skip p _ ih => cases p <;> simp [opt] at * <;> omega
  | start _ ih => simp [opt] at *; omega
  | more _ ih => simp [opt] at *; omega

theorem attained (H : ℤ) (xs : List ℤ) :
    Pay H false xs (opt H xs).1 ∧ Pay H true xs (opt H xs).2 := by
  induction xs with
  | nil => exact ⟨.stop _,.stop _⟩
  | cons v xs ih =>
    rw [opt]
    constructor
    · change Pay _ _ _ (max _ _)
      rcases le_total (opt H xs).1 ((opt H xs).2+v-H) with e|e
      · rw [max_eq_right e]
        exact .start ih.2
      · rw [max_eq_left e]
        exact .skip _ ih.1
    · change Pay _ _ _ (max _ _)
      rcases le_total (opt H xs).1 ((opt H xs).2+v) with e|e
      · rw [max_eq_right e]
        exact .more ih.2
      · rw [max_eq_left e]
        exact .skip _ ih.1

theorem identity (h0 : 0 ≤ w) (h1 : w ≤ H) (xs : List ℤ) :
    spill H w xs = max (opt H xs).1 ((opt H xs).2+w-H) := by
  induction xs generalizing w with
  | nil => simp only [spill,opt]; omega
  | cons v xs ih =>
    rw [spill, ih (by omega) (by omega), opt]
    have := cap (show 0 ≤ H by omega) xs
    dsimp only
    omega

theorem full (h : 0 ≤ H) (xs : List ℤ) :
    ∃ t, Pay H false xs t ∧ spill H H xs ≤ H+t ∧
      ∀ z, Pay H false xs z → z ≤ t := by
  refine ⟨_,(attained H xs).1,?_,fun z hz => ?_⟩
  · rw [identity h le_rfl]
    have := cap h xs
    omega
  · simpa using upper hz

theorem empty (h : 0 ≤ H) (xs : List ℤ) :
    spill H 0 xs = (opt H xs).1 := by
  rw [identity le_rfl h]
  have := cap h xs
  omega

/-- Diameter of the possible integer carries in a halving string.
M is the modulus, c the power of two accumulated on the string.
The left residues belong to a common half-open interval of length M. -/
theorem carry_diameter {c M W x y z t k j base : ℤ}
    (pos : 0 ≤ c) (span : z-t ≤ W)
    (a : x = c*z-M*k) (b : y = c*t-M*j)
    (lo : base ≤ x) (hi : y < base+M) :
    M*(k-j) < c*W+M := by
  have e := mul_le_mul_of_nonneg_left span pos
  linarith

/-- Replaying any chosen halving carry fixes the endpoint. -/
theorem endpoint {c M x z t k : ℤ} (pos : 0 < c)
    (a : x = c*z-M*k) (b : x = c*t-M*k) : z = t := by
  exact mul_left_cancel₀ (ne_of_gt pos) (show c*z = c*t by omega)

#print axioms Drawdown.full
#print axioms Drawdown.empty
#print axioms Drawdown.carry_diameter
#print axioms Drawdown.endpoint
end Drawdown
