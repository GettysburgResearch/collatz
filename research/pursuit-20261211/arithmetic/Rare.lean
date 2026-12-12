import Seven
/-!
Discount each occurrence of the triple 111 by a factor of 2^16.
The four-word transfer below clears four such denominators per step.
-/
namespace Rare
open Seven

def price4 (i j e u v a : Nat) :=
  if (u+v+a)%2=e then
    choose i u * choose j v * choose (4-(i+j)) a * 19^(u+v+a) * 2^(16*(4-a))
  else 0

def apply4 (i j e : Nat) (f : Nat → Nat → Nat) : Nat :=
  sumTo (fun u => sumTo (fun v =>
    sumTo (fun a => price4 i j e u v a * f (4-(u+v+a)) u) (4-(i+j))) j) i

def rate := 3086 * 2^64

def test4 : Bool := (List.range 5).all fun i => (List.range (5-i)).all fun j =>
  decide (0 < F i j ∧ apply4 i j 0 F ≤ rate * F i j ∧
                      apply4 i j 1 F ≤ rate * F i j)

set_option maxHeartbeats 6000000 in
theorem table : test4 = true := by decide +kernel

theorem certified4 {i j : Nat} (h : i+j ≤ 4) :
    0 < F i j ∧ apply4 i j 0 F ≤ rate * F i j ∧
                apply4 i j 1 F ≤ rate * F i j := by
  have ht := table
  unfold test4 at ht
  have a := List.all_eq_true.mp ht i (List.mem_range.mpr (by omega))
  exact of_decide_eq_true (List.all_eq_true.mp a j (List.mem_range.mpr (by omega)))

private theorem sum_le {f g : Nat → Nat} {m k : Nat}
    (h : ∀ t, t ≤ m → f t ≤ k * g t) : sumTo f m ≤ k * sumTo g m := by
  induction m with
  | zero => exact h _ (by omega)
  | succ m ih =>
    rw [sumTo,sumTo,Nat.mul_add]
    exact Nat.add_le_add (ih (fun t ht => h t (by omega))) (h _ (by omega))

theorem apply4_le {f : Nat → Nat → Nat} {k : Nat}
    (h : ∀ a b, a+b ≤ 4 → f a b ≤ k * F a b)
    (i j e : Nat) (valid : i+j ≤ 4) : apply4 i j e f ≤ k * apply4 i j e F := by
  apply sum_le
  intro u hu
  apply sum_le
  intro v hv
  apply sum_le
  intro a ha
  rw [Nat.mul_left_comm k]
  exact Nat.mul_le_mul_left _ (h _ _ (by omega))

/-- At each node take the larger of the two possible XOR prescriptions.
Descendant nodes may make fresh decisions. -/
def worst4 : Nat → Nat → Nat → Nat
  | 0, _, _ => 1
  | n+1,i,j => max (apply4 i j 0 (worst4 n)) (apply4 i j 1 (worst4 n))

theorem adaptive (n i j : Nat) (h : i+j ≤ 4) :
    worst4 n i j ≤ rate^n * F i j := by
  induction n generalizing i j with
  | zero => simp [worst4]; have := (certified4 h).1; omega
  | succ n ih =>
    obtain ⟨_,h₀,h₁⟩ := certified4 h
    rw [worst4,Nat.pow_succ,Nat.mul_assoc]
    exact Nat.max_le.mpr ⟨(Nat.le_trans (apply4_le ih _ _ 0 h) (Nat.mul_le_mul_left _ h₀)),
                 (Nat.le_trans (apply4_le ih _ _ 1 h) (Nat.mul_le_mul_left _ h₁))⟩


-- u = 8.392, b=19/2^16.  (u-b) (u(u-1)-19) ≥ 19^2.
-- Per N, the price for 0.001 N hits and a deficit of 0.006 N ones is
-- at most (16 + 6 * 4.25) / 1000 extra bits.
theorem budget :
    (8392*2^16 - 19000)*(8392*(8392-1000) - 19*1000^2) ≥
      19^2*1000^3*2^16 ∧
    19^4 < 2^17 ∧
    14951*4 + 16*4 + 6*17 < 14994*4 ∧
    2*1585*16000 + 3*1585 < 3*17000*1000 ∧
    18*1000000 - 1585*6 > 17*1000000 := by decide +kernel

end Rare
#print axioms Rare.table
#print axioms Rare.adaptive
#print axioms Rare.budget
