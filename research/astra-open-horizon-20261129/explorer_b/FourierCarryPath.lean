import Std

namespace CollatzHorizon.FourierCarryPath

/-- A complete modular carry on the adjacent-pair frequencies. -/
inductive Trace (d : Int) : Int → List (Nat × Int) → Int → Prop where
  | nil (x : Int) : Trace d x [] x
  | cons (x y z : Int) (k : Nat) (t : Int) (rest : List (Nat × Int))
      (edge : 4*x=3^k*y+d*t) (tail : Trace d y rest z) :
      Trace d x ((k,t)::rest) z

def total : List (Nat × Int) → Nat
  | [] => 0
  | (k,_) :: tail => k + total tail

theorem sameCarries :
    ∀ (w : List (Nat × Int)) (d x y X Y : Int),
    Trace d x w X → Trace d y w Y →
    4^w.length*(x-y) = 3^(total w)*(X-Y) := by
  intro w
  induction w with
  | nil =>
    intro d x y X Y h j
    cases h
    cases j
    simp [total]
  | cons pair w ih =>
    rcases pair with ⟨k,t⟩
    intro d x y X Y h j
    cases h with
    | cons _ x' _ _ _ _ he ht =>
      cases j with
      | cons _ y' _ _ _ _ je jt =>
        have hc := ih d x' y' X Y ht jt
        simp only [List.length_cons, Int.pow_succ, total, Int.pow_add]
        have q : 4*(x-y) = (3:Int)^k*(x'-y') := by grind
        calc
          4^w.length*4*(x-y) = 4^w.length*(4*(x-y)) := by ac_rfl
          _ = 4^w.length*(3^k*(x'-y')) := by rw [q]
          _ = 3^k*(4^w.length*(x'-y')) := by ac_rfl
          _ = 3^k*(3^(total w)*(X-Y)) := by rw [hc]
          _ = 3^k*3^(total w)*(X-Y) := by ac_rfl

theorem smallEndsNoCarry (d x y t : Int) (k : Nat) (hk : k ≤ 2)
    (hd : 0 < d) (hx : -d < 16*x ∧ 16*x < d)
    (hy : -d < 16*y ∧ 16*y < d)
    (edge : 4*x=3^k*y+d*t) : t = 0 := by
  have hs : -d < d*t ∧ d*t < d := by
    have hk' : k=0 ∨ k=1 ∨ k=2 := by omega
    rcases hk' with h|h|h <;> subst k <;> simp only [Int.reducePow, Int.one_mul] at edge <;> omega
  have h0 : t ≤ -1 ∨ t = 0 ∨ 1 ≤ t := by omega
  rcases h0 with h|h|h
  · have h' := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt hd)
    simp at h'
    omega
  · exact h
  · have h' := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt hd)
    simp at h'
    omega

#print axioms sameCarries
#print axioms smallEndsNoCarry

end CollatzHorizon.FourierCarryPath
