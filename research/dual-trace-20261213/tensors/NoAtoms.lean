import Std

/-! Finite kernels in NO_ATOMS.md. A step may span an entire gap,
so intermediate values need not be integral. -/

namespace NoAtoms

structure Step where
  wind : Nat
  len : Nat
  defect : Int

/-- Same endpoints and defect convention as Section 1.3. -/
inductive Track : List Step → Int → Int → Prop
  | nil (x : Int) : Track [] x x
  | cons {x y z : Int} {e : Step} {es : List Step}
      (h : ((2^e.wind : Nat) : Int)*y - ((3^e.len : Nat) : Int)*x = e.defect)
      (tail : Track es y z) : Track (e::es) x z

theorem telescope {es : List Step} {x z : Int} (one : Track es x z)
    {y w : Int} (two : Track es y w) :
    ((2^(es.map Step.wind).sum : Nat) : Int)*(z-w) =
      ((3^(es.map Step.len).sum : Nat) : Int)*(x-y) := by
  induction one generalizing y w with
  | nil =>
    cases two
    simp
  | @cons x x' z e es h tail ih =>
    cases two with
    | @cons _ y' _ _ _ g rest =>
      have first : ((2^e.wind : Nat) : Int)*(x'-y') =
                  ((3^e.len : Nat) : Int)*(x-y) := by grind
      have next := ih rest
      simp only [List.map_cons, List.sum_cons, Nat.pow_add, Int.natCast_mul]
      rw [Int.mul_assoc, next, Int.mul_left_comm, first]
      ac_rfl

theorem congruence {es : List Step} {x z y w : Int}
    (one : Track es x z) (two : Track es y w) :
    ((2^(es.map Step.wind).sum : Nat) : Int) ∣ x-y := by
  have h : ((2^(es.map Step.wind).sum : Nat) : Int) ∣
            ((3^(es.map Step.len).sum : Nat) : Int)*(x-y) :=
    ⟨z-w, (telescope one two).symm⟩
  have hp := Nat.Coprime.pow (es.map Step.wind).sum (es.map Step.len).sum
                (by decide : Nat.Coprime 2 3)
  rw [Int.ofNat_dvd_left, Int.natAbs_mul, Int.natAbs_natCast] at h
  rw [Int.ofNat_dvd_left]
  exact hp.dvd_of_dvd_mul_left h

/-- Integer rounding in Section 2, with all errors measured after
multiplication by a common denominator. P and Q are the two
multipliers, u and v the two endpoint errors, d the accumulated
drift error. -/
theorem rounded (P Q M : Nat) (x y u v d : Int)
    (eq : (M : Int)*((P : Int)*y-(Q : Int)*x) = (P : Int)*v-(Q : Int)*u+d)
    (small : P*v.natAbs + Q*u.natAbs + d.natAbs < M) :
    (P : Int)*y = (Q : Int)*x := by
  have h := Int.natAbs_add_le ((P : Int)*v-(Q : Int)*u) d
  rw [← eq, Int.natAbs_mul, Int.natAbs_natCast] at h
  have g := Int.natAbs_sub_le ((P : Int)*v) ((Q : Int)*u)
  rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_natCast, Int.natAbs_natCast] at g
  apply Int.eq_of_sub_eq_zero
  apply Classical.byContradiction
  intro hne
  have hm := Nat.le_mul_of_pos_right M (Int.natAbs_pos.mpr hne)
  omega

#print axioms telescope
#print axioms congruence
#print axioms rounded

end NoAtoms
