import Std

namespace SignedRiesz

/-- At a negative odd target -v, any negative predecessor -u
    with odd exponent d+1 obeys the physical size bound. -/
theorem negative_parent_bound (u v d : Nat) (hv : 0 < v)
    (h : 3*u = 2^(d+1)*v+1) : u ≤ 2^d*v := by
  rw [Nat.pow_succ, Nat.mul_right_comm (2^d) 2 v] at h
  have hp : 0 < 2^d*v := Nat.mul_pos (Nat.pow_pos (by decide)) hv
  omega

/-- A path-wise bound for the denominator in the signed atomic eigenweight. -/
theorem product_bound (a k : Nat → Nat)
    (h : ∀ i, a (i+1) ≤ k i * a i) (n : Nat) :
    a n ≤ (List.ofFn (fun i : Fin n => k i.val)).prod * a 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.ofFn_succ_last, List.prod_append]
    simp only [List.prod_cons, List.prod_nil, Nat.mul_one, Fin.val_last, Fin.val_castSucc]
    simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using
      (Nat.le_trans (h n) (Nat.mul_le_mul_left (k n) ih))

/-- Positive and negative integer representatives at the same conductor
    cannot both be small. -/
theorem opposite_residue_size (n m d : Nat) (hn : 0 < n)
    (hd : d ∣ n+m) (hm : 2*m ≤ d) : d ≤ 2*n := by
  have hpos : 0 < n+m := by omega
  have hle := Nat.le_of_dvd hpos hd
  omega

/-- Clearing the shortcut map denominators on native odd input. -/
theorem odd_corrected_ratio (x y : Nat) (h : 2*y = 3*x+1) :
    2*y-1 = 3*x ∧ 2*y = 3*x+1 := by omega

#print axioms negative_parent_bound
#print axioms product_bound
#print axioms opposite_residue_size
#print axioms odd_corrected_ratio

end SignedRiesz
