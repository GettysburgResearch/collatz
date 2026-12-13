import Std

/-!
The arithmetic end of FIRST_UNKNOWN §5 and POLE_RECORDS §5.
No topology or rational recognition of a limit is needed.
A finite chain of transition congruences is multiplied out. Two
returns to the same approximate center eliminate that center, and
a growing power of the common denominator divides a fixed difference.

All centers can vary with the precision. The denominator divisor p
is arbitrary above one, including p = 3.
-/

namespace Collatz.Denominators

abbrev Centers := Nat → Nat → Int

/-- A center is indexed by position and congruence depth. -/
def Deviation (x : Nat → Int) (c : Centers) (i r : Nat) : Int :=
  x i - c i r

/-- For each modulus, the signed deviations obey the chain relation. -/
def Transport (x : Nat → Int) (c : Centers) (A B : Nat → Nat) : Prop :=
  ∀ i r, (3:Int)^r ∣ (A i:Int) * Deviation x c (i+1) r -
                       (B i:Int) * Deviation x c i r

theorem segment {x : Nat → Int} {c : Centers} {A B : Nat → Nat} {p : Nat}
    (ha : ∀ i, 0 < A i ∧ p ∣ A i)
    (hb : ∀ i, Nat.Coprime p (B i))
    (step : Transport x c A B) (n : Nat) :
    ∃ a b : Nat, 0 < a ∧ p^n ∣ a ∧ Nat.Coprime p b ∧
      ∀ r, (3:Int)^r ∣ (a:Int) * Deviation x c n r -
                        (b:Int) * Deviation x c 0 r := by
  induction n with
  | zero =>
    exact ⟨1, 1, by decide, by simp, by simp, fun r => by simp⟩
  | succ n ih =>
    obtain ⟨a,b,apos,pa,pb,hold⟩ := ih
    refine ⟨a*A n, b*B n, Nat.mul_pos apos (ha n).1, ?_,
             pb.mul_right (hb n), ?_⟩
    · rw [Nat.pow_succ]
      exact Nat.mul_dvd_mul pa (ha n).2
    · intro r
      have h := Int.dvd_add (Int.dvd_mul_of_dvd_right (b := (a:Int)) (step n r))
        (Int.dvd_mul_of_dvd_right (b := (B n:Int)) (hold r))
      simp only [Int.natCast_mul]
      rw [show (a:Int) * A n * Deviation x c (n+1) r -
          (b:Int) * B n * Deviation x c 0 r =
          (a:Int)*((A n:Int) * Deviation x c (n+1) r -
            (B n:Int) * Deviation x c n r) +
          (B n:Int)*((a:Int) * Deviation x c n r -
            (b:Int) * Deviation x c 0 r) by grind]
      exact h

theorem allDepths {u : Int} (h : ∀ r : Nat, (3:Int)^r ∣ u) : u = 0 := by
  apply Int.eq_zero_of_dvd_of_natAbs_lt_natAbs (h u.natAbs)
  rw [Int.natAbs_pow]
  exact Nat.lt_pow_self (by decide : 1 < (3:Int).natAbs)

/-- Equal centers at both returns allow exact elimination over the integers. -/
theorem twoReturns {x : Nat → Int} {c : Centers} {i j a b f g : Nat}
    (ri : ∀ r, c i r = c 0 r)
    (rj : ∀ r, c j r = c 0 r)
    (si : ∀ r, (3:Int)^r ∣ (a:Int) * Deviation x c i r -
                              (b:Int) * Deviation x c 0 r)
    (sj : ∀ r, (3:Int)^r ∣ (f:Int) * Deviation x c j r -
                              (g:Int) * Deviation x c 0 r) :
    ((g:Int)-f) * ((a:Int) * (x i - x 0)) =
    ((b:Int)-a) * ((f:Int) * (x j - x 0)) := by
  apply Int.sub_eq_zero.mp
  apply allDepths
  intro r
  have hi := si r
  have hj := sj r
  simp only [Deviation, ri, rj] at hi hj
  have h := Int.dvd_sub
    (Int.dvd_mul_of_dvd_right (b := (g:Int)-f) hi)
    (Int.dvd_mul_of_dvd_right (b := (b:Int)-a) hj)
  rw [show ((g:Int)-f) * ((a:Int) * (x i - x 0)) -
      ((b:Int)-a) * ((f:Int) * (x j - x 0)) =
      ((g:Int)-f) * ((a:Int) * (x i - c 0 r) - (b:Int) * (x 0 - c 0 r)) -
      ((b:Int)-a) * ((f:Int) * (x j - c 0 r) - (g:Int) * (x 0 - c 0 r)) by grind]
  exact h

theorem noReturns {x : Nat → Int} {c : Centers} {A B : Nat → Nat} {p : Nat}
    (hp : 1 < p)
    (ha : ∀ i, 0 < A i ∧ p ∣ A i)
    (hb : ∀ i, Nat.Coprime p (B i))
    (step : Transport x c A B)
    (ret : ∀ n, ∃ i, n ≤ i ∧ x 0 < x i ∧ ∀ r, c i r = c 0 r) : False := by
  obtain ⟨i, _, hxi, ri⟩ := ret 1
  obtain ⟨a, b, apos, _, _, si⟩ := segment ha hb step i
  let D := (a:Int) * (x i - x 0)
  have hD : D ≠ 0 := Int.mul_ne_zero (by omega) (by omega)
  obtain ⟨j, hj, _, rj⟩ := ret D.natAbs
  obtain ⟨f,g,_,pf,pg,sj⟩ := segment ha hb step j
  have h := twoReturns ri rj si sj
  have div : (f:Int) ∣ (g:Int) * D := by
    refine ⟨D + ((b:Int)-a) * (x j - x 0), ?_⟩
    change ((g:Int)-f)*D = _ at h
    grind
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_mul, Int.natAbs_natCast,
      Int.natAbs_natCast] at div
  have pd := (pg.pow_left j).dvd_of_dvd_mul_left (Nat.dvd_trans pf div)
  have small := Nat.le_of_dvd (Int.natAbs_pos.mpr hD) pd
  have large := Nat.lt_pow_self (n := j) hp
  omega

/-- A repeated edge may be tested arbitrarily late, after any desired
power of three divides the deviations from the specified centers. -/
theorem recurringEdges {x : Nat → Int} {c : Centers} {A B : Nat → Nat}
    (approx : ∀ r, ∃ N, ∀ n, N ≤ n → (3:Int)^r ∣ Deviation x c n r)
    (edges : ∀ i N, ∃ j, N ≤ j ∧ c i = c j ∧ c (i+1) = c (j+1) ∧
        A i = A j ∧ B i = B j ∧
        (A i:Int) * x (i+1) - (B i:Int) * x i =
        (A j:Int) * x (j+1) - (B j:Int) * x j) :
    Transport x c A B := by
  intro i r
  obtain ⟨N, hN⟩ := approx r
  obtain ⟨j,hj,hi,hs,ha,hb,eq⟩ := edges i N
  have h := Int.dvd_sub
    (Int.dvd_mul_of_dvd_right (b := (A j:Int)) (hN (j+1) (by omega)))
    (Int.dvd_mul_of_dvd_right (b := (B j:Int)) (hN j hj))
  simp only [Deviation, Int.mul_sub] at h ⊢
  have same :
      (A i:Int) * x (i+1) - (A i:Int) * c (i+1) r -
       ((B i:Int) * x i - (B i:Int) * c i r) =
      (A j:Int) * x (j+1) - (A j:Int) * c (j+1) r -
       ((B j:Int) * x j - (B j:Int) * c j r) := by
    rw [hi, hs, ha, hb]
    rw [ha,hb] at eq
    omega
  rw [same]
  exact h

private theorem eventuallyRecurs {α : Type} (word : Nat → α) (letters : List α) :
    ∃ N, ∀ i, N ≤ i → word i ∈ letters → ∀ s, ∃ j, s ≤ j ∧ word i = word j := by
  induction letters with
  | nil => exact ⟨0, fun _ _ hi => False.elim (List.not_mem_nil hi)⟩
  | cons u tail ih =>
    obtain ⟨N,hN⟩ := ih
    by_cases hu : ∀ s, ∃ j, s ≤ j ∧ u = word j
    · refine ⟨N, ?_⟩
      intro i hi hw
      rcases List.mem_cons.mp hw with e | htail
      · rw [e]
        exact hu
      · exact hN i hi htail
    · obtain ⟨n, hn⟩ := Classical.not_forall.mp hu
      refine ⟨N+n, ?_⟩
      intro i hi hw
      rcases List.mem_cons.mp hw with e | htail
      · exact False.elim (hn ⟨i, by omega, e.symm⟩)
      · exact hN i (by omega) htail

abbrev Edge := (Nat → Int) × (Nat → Int) × Nat × Nat × Int

def edge (x : Nat → Int) (c : Centers) (A B : Nat → Nat) (i : Nat) : Edge :=
  (c i, c (i+1), A i, B i, (A i:Int)*x (i+1) - (B i:Int)*x i)

/-- Finite collection of center and edge types, with eventual ternary
approximation at every precision. No assumption that centers are rational
numbers, or that the approximations at different depths are compatible. -/
theorem finiteAlphabet {x : Nat → Int} {c : Centers} {A B : Nat → Nat} {p : Nat}
    (hp : 1 < p)
    (ha : ∀ i, 0 < A i ∧ p ∣ A i)
    (hb : ∀ i, Nat.Coprime p (B i))
    (increasing : ∀ i j, i < j → x i < x j)
    (approx : ∀ r, ∃ N, ∀ n, N ≤ n → (3:Int)^r ∣ Deviation x c n r)
    (finite : ∃ letters : List Edge, ∀ i, edge x c A B i ∈ letters) : False := by
  obtain ⟨letters, hall⟩ := finite
  obtain ⟨N,hN⟩ := eventuallyRecurs (edge x c A B) letters
  let y k := x (N+k)
  let d k := c (N+k)
  let a k := A (N+k)
  let b k := B (N+k)
  have trans : Transport y d a b := by
    apply recurringEdges
    · intro r
      obtain ⟨K,hK⟩ := approx r
      exact ⟨K, fun i hi => hK (N+i) (by omega)⟩
    · intro i s
      obtain ⟨j,hj,e⟩ := hN (N+i) (by omega) (hall _) (N+s)
      obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show N ≤ j by omega)
      subst j
      simp only [edge, Prod.mk.injEq] at e
      exact ⟨k, by omega, e⟩
  apply noReturns hp (fun i => ha (N+i)) (fun i => hb (N+i)) trans
  intro n
  obtain ⟨j,hj,e⟩ := hN N (Nat.le_refl N) (hall _) (N+n+1)
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show N ≤ j by omega)
  subst j
  simp only [edge, Prod.mk.injEq] at e
  refine ⟨k, by omega, increasing (N+0) (N+k) (by omega), ?_⟩
  intro r
  exact congrFun e.1.symm r

end Collatz.Denominators

#print axioms Collatz.Denominators.finiteAlphabet

#print axioms Collatz.Denominators.recurringEdges
#print axioms Collatz.Denominators.noReturns
