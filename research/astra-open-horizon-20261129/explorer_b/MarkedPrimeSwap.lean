import Std

namespace CollatzHorizon.MarkedPrimeSwap

def total (xs : List α) (f : α → Int) : Int :=
  match xs with
  | [] => 0
  | x :: rest => f x + total rest f

private theorem rightFactor (xs : List α) (f : α → Int) (c : Int) :
    total xs f * c = total xs (fun x => f x * c) := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp [total, Int.add_mul, ih]

private theorem leftFactor (xs : List α) (f : α → Int) (c : Int) :
    c * total xs f = total xs (fun x => c * f x) := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp [total, Int.mul_add, ih]

private theorem sumCongr (xs : List α) (f g : α → Int) (h : ∀ x, f x = g x) :
    total xs f = total xs g := by
  have he : f = g := funext h
  rw [he]

/-- The exchanged-coordinate inner product equals the reduced-density
trace, on finite real integer arrays. The outside indices may include
the ordinary core and any number of other prime coordinates. -/
theorem swapTrace (is : List ι) (xs : List α) (ys : List β)
    (a : α → ι → Int) (b : β → ι → Int) :
    total is (fun i => total is (fun j =>
      total xs (fun x => a x i * a x j) * total ys (fun y => b y j * b y i)))
      = total is (fun i => total is (fun j => total xs (fun x =>
        total ys (fun y => (a x i * b y j) * (a x j * b y i))))) := by
  apply sumCongr
  intro i
  apply sumCongr
  intro j
  rw [rightFactor]
  apply sumCongr
  intro x
  rw [leftFactor]
  apply sumCongr
  intro y
  ac_rfl

/-- Exchanging marked prime coordinates preserves the literal product. -/
theorem sameProduct (s t r u rest : Nat) :
    (s * (r * rest)) * (t * u) = (s * (u * rest)) * (t * r) := by
  ac_rfl

/-- The necessary gcd gate when two restricted divisors occur a prescribed
positive distance apart in the product count. -/
theorem shiftedDivisorGate (a b n h : Nat) (ha : a ∣ n) (hb : b ∣ n+h) :
    Nat.gcd a b ∣ h := by
  have h₁ := Nat.dvd_trans (Nat.gcd_dvd_left a b) ha
  have h₂ := Nat.dvd_trans (Nat.gcd_dvd_right a b) hb
  exact (Nat.dvd_add_right h₁).mp h₂

end CollatzHorizon.MarkedPrimeSwap

#print axioms CollatzHorizon.MarkedPrimeSwap.swapTrace
#print axioms CollatzHorizon.MarkedPrimeSwap.sameProduct
#print axioms CollatzHorizon.MarkedPrimeSwap.shiftedDivisorGate
