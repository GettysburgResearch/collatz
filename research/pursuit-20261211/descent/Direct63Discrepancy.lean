import Std

/-!
Word-to-residue and exponent calculations used in DISCREPANCY.md.
The word is listed from the latest departure to the earliest.
Each pair (a,c) specifies 2^a · new = 3 · old + c.
-/

namespace Direct63.Discrepancy

inductive Segment : List (Nat × Nat) → Nat → Nat → Prop where
  | nil (x : Nat) : Segment [] x x
  | step {x y z a c : Nat} {w : List (Nat × Nat)}
      (h : Segment w x y) (e : 2^a*z = 3*y+c) :
      Segment ((a,c)::w) x z

theorem sameWordDvd {w : List (Nat × Nat)} {x y z v : Nat}
    (h : Segment w x y) (g : Segment w z v) : 3^w.length ∣ y-v := by
  induction h generalizing z v with
  | nil => simp
  | @step x r y a c w h e ih =>
    cases g with
    | @step _ t _ _ _ _ j f =>
      have hcop := Nat.Coprime.pow (w.length+1) a
        (show Nat.Coprime 3 2 by decide +kernel)
      apply hcop.dvd_of_dvd_mul_left
      rw [Nat.mul_sub_left_distrib, e, f, Nat.add_sub_add_right,
          ← Nat.mul_sub_left_distrib, Nat.pow_succ, Nat.mul_comm (3^w.length)]
      exact Nat.mul_dvd_mul_left 3 (ih j)

/-- Two integral segments sharing a word and a final dyadic rescaling
    give the same endpoint modulo 3 to the word length. -/
theorem endpoint {w : List (Nat × Nat)} {x y z v b : Nat}
    (h : Segment w x (2^b*y)) (g : Segment w z (2^b*v)) :
    y % (3^w.length) = v % (3^w.length) := by
  have hcop := Nat.Coprime.pow w.length b
    (show Nat.Coprime 3 2 by decide +kernel)
  have aux {u t : Nat} (hle : t ≤ u)
      (hd : 3^w.length ∣ 2^b*u-2^b*t) :
      u % (3^w.length) = t % (3^w.length) := by
    rw [← Nat.mul_sub_left_distrib] at hd
    obtain ⟨k,hk⟩ := hcop.dvd_of_dvd_mul_left hd
    apply Nat.mod_eq_mod_iff.mpr
    refine ⟨0,k,?_⟩
    rw [Nat.mul_comm k, ← hk]
    omega
  rcases Nat.le_total y v with l | l
  · exact (aux l (sameWordDvd g h)).symm
  · exact aux l (sameWordDvd h g)

set_option exponentiation.threshold 100000 in
theorem costs :
    2^15849 < 3^10000 ∧ 3^200 < 2^317 ∧
    100^317 < 3^190 * 63^200 * 37^117 ∧
    4151 * 15850 + 1700 * 10000 < 5230 * 15849 ∧
    300 * 523 < 160 * 1000 ∧ 300 * (1000-523) > 140 * 1000 ∧
    140 * 950 < 140 * 1000 ∧ 140 * (1000-950) > 6 * 1000 := by
  decide +kernel

end Direct63.Discrepancy

#print axioms Direct63.Discrepancy.endpoint
#print axioms Direct63.Discrepancy.costs
