import Landing

/-! Exact critical test, a simultaneous passing pair on a full cylinder,
and the affine collision bound from LISTS. -/
namespace Exchange.Critical
open Exchange

def passes (x : ℤ) (n : ℕ) : Prop :=
  ∀ t : ℕ, t ≤ n → 2^t ≤ (3:ℕ)^grade 1 x t

theorem liftGrade (x h : ℤ) (n t : ℕ) (ht : t ≤ n) :
    grade 1 (x + 2^n*h) t = grade 1 x t := by
  have he := (scaled 1 x (2^(n-t)*h) (by decide) t).1
  rw [one_mul, ← mul_assoc, ← pow_add, Nat.add_sub_of_le ht] at he
  exact he

theorem liftPass (x h : ℤ) (n : ℕ) (hp : passes x n) :
    passes (x + 2^n*h) n := by
  intro t ht
  rw [liftGrade x h n t ht]
  exact hp t ht

theorem mergeOffset (x d : ℤ) (t : ℕ)
    (hq : grade 1 (x+d) t = grade 1 x t)
    (he : orbit 1 (x+d) t = orbit 1 x t) :
    3^grade 1 x t * d = intercept x t - intercept (x+d) t := by
  have ha := equation (x+d) t
  rw [he, hq] at ha
  linear_combination equation x t - ha

theorem shiftMerged (x y h : ℤ) (n : ℕ)
    (hq : grade 1 x n = grade 1 y n)
    (ho : orbit 1 x n = orbit 1 y n) :
    orbit 1 (x+2^n*h) n = orbit 1 (y+2^n*h) n := by
  have a := (scaled 1 x h (by decide) n).2
  have b := (scaled 1 y h (by decide) n).2
  rw [one_mul, ho, hq] at a
  rw [one_mul] at b
  exact a.trans b.symm

set_option maxRecDepth 12000
set_option maxHeartbeats 3000000

theorem pairCheck :
    (∀ t : Fin 35, 2^t.val ≤ (3:ℕ)^grade 1 15231450875 t.val ∧
                   2^t.val ≤ (3:ℕ)^grade 1 15231450879 t.val) ∧
    grade 1 15231450875 34 = 22 ∧ grade 1 15231450879 34 = 22 ∧
    orbit 1 15231450875 34 = 27822043514 ∧
    orbit 1 15231450879 34 = 27822043514 := by
  decide +kernel

theorem pairCylinder (h : ℤ) :
    let x := 15231450875 + 2^34*h
    passes x 34 ∧ passes (x+4) 34 ∧
    grade 1 x 34 = grade 1 (x+4) 34 ∧
    orbit 1 x 34 = orbit 1 (x+4) 34 := by
  dsimp only
  rw [show 15231450875 + 2^34*h + 4 = 15231450879 + 2^34*h by ring]
  obtain ⟨hp, h1, h2, h3, h4⟩ := pairCheck
  refine ⟨liftPass _ _ _ ?_, liftPass _ _ _ ?_, ?_,
     shiftMerged _ _ _ _ (h1.trans h2.symm) (h3.trans h4.symm)⟩
  · intro t ht
    exact (hp ⟨t, by omega⟩).1
  · intro t ht
    exact (hp ⟨t, by omega⟩).2
  · rw [liftGrade _ _ _ _ le_rfl, liftGrade _ _ _ _ le_rfl, h1, h2]

#print axioms mergeOffset
#print axioms pairCylinder
end Exchange.Critical
