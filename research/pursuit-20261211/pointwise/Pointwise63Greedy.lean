import Std

/-!
Finite combinatorics for the exceptional-subspace argument.
The list is stored with the earliest coordinate at the right.
An arbitrary type α indexes test points. In the application these are
integral points of the rational subspace, with the forms cleared of
denominators. All that matters for the pivot rules is vanishing.
Scores are the three rounded local upper bounds added together and
scaled by a common positive integer denominator, before centering.
The Diophantine theorems and the rational minor bounds are external.
-/

namespace Pointwise63.Greedy

theorem small_boundary (k : Nat) (c : Nat → Nat)
    (origin : c 0 = 1) (pos : 0 < k) (bound : c (100*k) ≤ 2^(9*k)) :
    ∃ j < 100*k, 8*c (j+1) ≤ 9*c j := by
  by_cases yes : ∃ j < 100*k, 8*c (j+1) ≤ 9*c j
  · exact yes
  have grow : ∀ j ≤ 100*k, 9^j ≤ 8^j * c j := by
    intro j hj
    induction j with
    | zero => simp [origin]
    | succ j ih =>
      have step : 9 * c j < 8 * c (j + 1) :=
        Nat.lt_of_not_le (fun h => yes ⟨j, hj, h⟩)
      have a := Nat.mul_le_mul_right 9 (ih (by omega))
      have b := Nat.mul_le_mul_left (8^j) (Nat.le_of_lt step)
      rw [Nat.pow_succ,Nat.pow_succ]
      rw [Nat.mul_assoc, Nat.mul_comm (c j)] at a
      rw [Nat.mul_assoc (8^j)]
      exact Nat.le_trans a b
  have h := Nat.le_trans (grow _ (Nat.le_refl _)) (Nat.mul_le_mul_left _ bound)
  rw [Nat.pow_mul, Nat.pow_mul 8, Nat.pow_mul 2, ← Nat.mul_pow] at h
  exact False.elim (Nat.not_le_of_gt
    (Nat.pow_lt_pow_left (by decide : 8^100*2^9 < 9^100) (by omega : k ≠ 0)) h)

variable {α : Type}

structure Slot (α : Type) where
  coord : α → Int
  change : α → Int
  isX : Bool
  score : Int

def value (newForm : Bool) (a : Slot α) (x : α) : Int :=
  if newForm then a.change x else a.coord x

def ker (newForm : Bool) (s : List (Slot α)) (x : α) : Prop :=
  ∀ a ∈ s, value newForm a x = 0

theorem ker_cons (u : Bool) (a : Slot α) (s : List (Slot α)) (x : α) :
    ker u (a :: s) x ↔ value u a x = 0 ∧ ker u s x := by
  simp [ker]

def pivot (newForm : Bool) (a : Slot α) (s : List (Slot α)) : Prop :=
  ∃ x, ker newForm s x ∧ value newForm a x ≠ 0

def indep (newForm : Bool) : List (Slot α) → Prop
  | [] => True
  | a :: s => indep newForm s ∧ pivot newForm a s

def triangular : List (Slot α) → Prop
  | [] => True
  | a :: s => triangular s ∧
      ∀ x, ker false s x → (value false a x = 0 ↔ value true a x = 0)

open scoped Classical in
noncomputable def keep : List (Slot α) → List (Slot α)
  | [] => []
  | a :: s => if pivot false a s then a :: keep s else keep s

theorem keep_sub (s : List (Slot α)) : (keep s).Sublist s := by
  induction s with
  | nil => exact .slnil
  | cons a s ih =>
    rw [keep]
    split
    · exact ih.cons_cons a
    · exact ih.cons a

/-- The retained coordinates and their triangular replacements
    both give independent tests with the same common kernel. -/
theorem paired_bases (s : List (Slot α)) (ht : triangular s) :
    indep false (keep s) ∧ indep true (keep s) ∧
    ∀ x, (ker false (keep s) x ↔ ker false s x) ∧
         (ker true (keep s) x ↔ ker false s x) := by
  induction s with
  | nil => simp [indep, keep, ker]
  | cons a s ih =>
    rw [triangular] at ht
    obtain ⟨i,j,e⟩ := ih ht.1
    rw [keep]
    split
    next h =>
      obtain ⟨x,hx,hne⟩ := h
      refine ⟨⟨i, x, (e x).1.mpr hx, hne⟩,
        ⟨j, x, (e x).2.mpr hx, fun q => hne ((ht.2 x hx).mpr q)⟩, ?_⟩
      intro y
      rw [ker_cons, ker_cons false a s, ker_cons true, (e y).1, (e y).2]
      by_cases h : ker false s y
      · rw [ht.2 y h]
        simp
      · simp [h]
    next h =>
      refine ⟨i,j,?_⟩
      intro x
      rw [ker_cons, (e x).1, (e x).2]
      have eq : ker false s x → value false a x = 0 := by
        intro hx
        exact Classical.byContradiction (fun z => h ⟨x,hx,z⟩)
      simpa only [iff_and_self, and_self] using eq

def total (s : List (Slot α)) : Int := (s.map Slot.score).sum

def omittedX (s : List (Slot α)) : Prop :=
  ∃ l a r, s = l ++ a :: r ∧ a.isX = true ∧
    ∀ x, ker false (keep r) x → a.coord x = 0

theorem omission_or_score (s : List (Slot α)) (ht : triangular s)
    (budget : ∀ a ∈ s, a.isX = false → 0 ≤ a.score) :
    omittedX s ∨ total (keep s) ≤ total s := by
  induction s with
  | nil => exact Or.inr (by simp [keep, total])
  | cons a s ih =>
    rw [triangular] at ht
    rcases ih ht.1 (fun b hb => budget b (by simp [hb])) with miss | paid
    · obtain ⟨l,b,r,he,hb,hh⟩ := miss
      exact Or.inl ⟨a::l,b,r,by rw [he,List.cons_append],hb,hh⟩
    · rw [keep]
      split
      next _ =>
        right
        simpa [total] using (Int.add_le_add_left paid a.score)
      next h =>
        by_cases hx : a.isX = true
        · left
          refine ⟨[],a,s,rfl,hx,?_⟩
          intro x eq
          have hk := ((paired_bases s ht.1).2.2 x).1.mp eq
          exact Classical.byContradiction (fun z => h ⟨x,hk,z⟩)
        · right
          have g := budget a (by simp) (by simp [hx])
          unfold total at *
          rw [List.map_cons,List.sum_cons]
          omega

/-- Given the nonnegative centered weight for every pair of bases,
    an X coordinate must be forced by retained earlier coordinates. -/
theorem forced_X (s : List (Slot α)) (ht : triangular s)
    (budget : ∀ a ∈ s, a.isX = false → 0 ≤ a.score)
    (neg : total s < 0)
    (proper : (keep s).length < s.length)
    (nonneg : ∀ q : List (Slot α), q.Sublist s → indep false q → indep true q →
       (∀ x, (ker false q x ↔ ker false s x) ∧ (ker true q x ↔ ker false s x)) →
         (q.length : Int) * total s ≤ (s.length : Int) * total q) :
    omittedX s := by
  rcases omission_or_score s ht budget with done | h
  · exact done
  obtain ⟨i,j,e⟩ := paired_bases s ht
  have a := nonneg _ (keep_sub s) i j e
  have b := Int.mul_le_mul_of_nonneg_left h (Int.natCast_nonneg s.length)
  have c := Int.mul_lt_mul_of_neg_right
    (show ((keep s).length : Int) < s.length by omega) neg
  omega

/-- Elementary size estimate for the smaller coordinates in a cleared
    linear relation. -/
theorem cancellation (z : List (Int × Int)) (h b : Nat) (x sum : Int)
    (small : ∀ f ∈ z, f.1.natAbs ≤ h ∧ f.2.natAbs ≤ b)
    (eq : sum*x + (z.map (fun f : Int × Int => f.1 * f.2)).sum = 0) :
    sum.natAbs*x.natAbs ≤ z.length * (h*b) := by
  have est : (z.map (fun f : Int × Int => f.1 * f.2)).sum.natAbs ≤ z.length * (h*b) := by
    clear eq
    induction z with
    | nil => simp
    | cons f z ih =>
      have hx := small f (by simp)
      have hy := ih (fun g hg => small g (by simp [hg]))
      rw [List.map_cons,List.sum_cons,List.length_cons,Nat.succ_mul,Nat.add_comm]
      apply Nat.le_trans (Int.natAbs_add_le ..)
      rw [Int.natAbs_mul]
      exact Nat.add_le_add (Nat.mul_le_mul hx.1 hx.2) hy
  have he : sum*x = -(z.map (fun f : Int × Int => f.1 * f.2)).sum := by omega
  rw [← Int.natAbs_mul, he, Int.natAbs_neg]
  exact est

end Pointwise63.Greedy

#print axioms Pointwise63.Greedy.small_boundary
#print axioms Pointwise63.Greedy.paired_bases
#print axioms Pointwise63.Greedy.forced_X
#print axioms Pointwise63.Greedy.cancellation
