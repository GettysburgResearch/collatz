import Probe

/-!
Finite carry for an affine observation with a denominator.
The output tape of long division has the same entropy as the input
since their blocks determine one another given two remainders.
-/
namespace AdaptiveProbe

def digit (d r : Nat) (w : Bool) : Bool := decide (d ≤ 2*r+w.toNat)

def carry (d r : Nat) (w : Bool) : Nat := (2*r + w.toNat)%d

theorem long_division (d r : Nat) (hr : r < d) (w : Bool) :
    d*(digit d r w).toNat + carry d r w = 2*r + w.toNat ∧
    carry d r w < d := by
  have hd : 0 < d := by omega
  have h : (2*r + w.toNat)/d = (digit d r w).toNat := by
    have hw : w.toNat ≤ 1 := by cases w <;> decide
    unfold digit
    by_cases hx : d ≤ 2*r + w.toNat
    · simp only [decide_eq_true hx, Bool.toNat_true]
      rw [Nat.div_eq_iff hd]
      omega
    · simp only [decide_eq_false hx, Bool.toNat_false]
      exact Nat.div_eq_of_lt (by omega)
  unfold carry
  rw [← h]
  exact ⟨Nat.div_add_mod _ _, Nat.mod_lt _ hd⟩

theorem word_relation (d : Nat) (w v : Nat → Bool) (r : Nat → Nat)
    (hr : ∀ i, d*(v i).toNat + r (i+1) = 2*r i + (w i).toNat) (n : Nat) :
    d*path v 0 n + r n = 2^n * r 0 + path w 0 n := by
  induction n with
  | zero => simp [path]
  | succ n ih =>
      rw [path,path,Nat.pow_succ,Nat.mul_add, Nat.mul_left_comm d 2,
        Nat.mul_comm (2^n) 2, Nat.mul_assoc 2 _ (r 0)]
      have h := hr n
      omega

theorem unique_block (d : Nat) (w w' v : Nat → Bool) (r r' : Nat → Nat)
    (h : ∀ i, d*(v i).toNat + r (i+1) = 2*r i + (w i).toNat)
    (h' : ∀ i, d*(v i).toNat + r' (i+1) = 2*r' i + (w' i).toNat)
    (n : Nat) (h0 : r 0 = r' 0) (hn : r n = r' n) :
    path w 0 n = path w' 0 n := by
  have hw := word_relation d w v r h n
  have hw' := word_relation d w' v r' h' n
  rw [h0,hn] at hw
  omega

theorem quotient_read (a b d x : Nat) (hd : 0 < d) :
    (a*x+b)/d = a*(x/d) + (a*(x%d)+b)/d := by
  have he : a*x+b = d*(a*(x/d)) + (a*(x%d)+b) := by
    calc
      a*x+b = a*(d*(x/d)+x%d)+b := by rw [Nat.div_add_mod]
      _ = d*(a*(x/d)) + (a*(x%d)+b) := by
        rw [Nat.mul_add,Nat.mul_left_comm a d,Nat.add_assoc]
  rw [he,Nat.mul_add_div hd]

theorem ordinary_step (d x : Nat) (hd : 0 < d) (w : Bool) :
    (2*x+w.toNat)/d = 2*(x/d)+(digit d (x%d) w).toNat ∧
    (2*x+w.toNat)%d = carry d (x%d) w := by
  let r := x%d
  obtain ⟨h,hlt⟩ := long_division d r (Nat.mod_lt _ hd) w
  have h' : 2*x+w.toNat =
      d*(2*(x/d)+(digit d r w).toNat) + carry d r w := by
    rw [Nat.mul_add, Nat.mul_left_comm d 2, Nat.add_assoc, h]
    unfold r
    have hdiv := Nat.div_add_mod x d
    omega
  rw [h', Nat.mul_add_div hd,Nat.div_eq_of_lt hlt,Nat.add_zero,Nat.mul_add_mod,Nat.mod_eq_of_lt hlt]
  exact ⟨rfl,rfl⟩

end AdaptiveProbe

#print axioms AdaptiveProbe.long_division
#print axioms AdaptiveProbe.word_relation
#print axioms AdaptiveProbe.unique_block
#print axioms AdaptiveProbe.quotient_read
#print axioms AdaptiveProbe.ordinary_step
