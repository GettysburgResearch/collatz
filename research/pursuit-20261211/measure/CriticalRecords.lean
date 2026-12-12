import Orbit12Clocks

/-!
Finite estimates for zero-drift comparisons.
A list of costs is written in reverse time, newest block first.
-/
namespace CriticalRecords

open Orbit12.Clocks

/-- At fixed terminal class, odd total and clock it suffices to record
the integer part of the correction. The class is scaled by 2^length. -/
theorem same_slot {v w : Word} {R : Int}
    (len : v.length = w.length) (cnt : wt v = wt w)
    (l : (3:Int)^wt v ∣ num v - R) (r : (3:Int)^wt w ∣ num w - R)
    (slot : bucket v = bucket w) : v = w := by
  apply decode v w len cnt
  have a := Int.emod_add_mul_ediv (num v) (3^wt v)
  have b := Int.emod_add_mul_ediv (num w) (3^wt w)
  have s := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd l)
  have t := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd r)
  unfold bucket at slot
  rw [cnt] at a s slot
  rw [s,slot] at a
  rw [t] at b
  omega

/-- Charge six units per unequal letter, allowing one unit per block. -/
def debt : List Nat → Nat
  | [] => 0
  | d::ds => (debt ds + 6*d) - 1

def marked : List Nat → Nat
  | [] => 0
  | d::ds => marked ds + if debt (d::ds) = 0 then 0 else 1

theorem charge (ds : List Nat) : marked ds + debt ds ≤ 6 * ds.sum := by
  induction ds with
  | nil => decide
  | cons d ds ih =>
    simp only [marked, debt, List.sum_cons]
    by_cases h : debt ds + 6*d - 1 = 0 <;> simp [h] <;> omega

theorem suffix (a b : List Nat) : 6 * a.sum ≤ a.length + debt (a++b) := by
  induction a with
  | nil => simp
  | cons d a ih =>
    simp only [List.sum_cons,List.length_cons,List.cons_append,debt]
    omega

theorem clean {a b : List Nat} (h : debt (a++b) = 0) : 6 * a.sum ≤ a.length := by
  simpa [h] using suffix a b

/-- On any interval the discrepancy of the two odd counts is at most
the number of disagreements, including if the interval cuts a block. -/
def unequal : Word → Word → Nat
  | p::u, q::v => (if p = q then 0 else 1) + unequal u v
  | _, _ => 0

theorem cost {u v : Word} (len : u.length = v.length) :
    wt u ≤ wt v + unequal u v ∧ wt v ≤ wt u + unequal u v := by
  induction u generalizing v with
  | nil => cases v <;> simp_all [wt]
  | cons p u ih =>
    cases v with
    | nil => simp at len
    | cons q v =>
      simp only [List.length_cons] at len
      obtain ⟨a,b⟩ := ih (Nat.succ.inj len)
      cases p <;> cases q <;> simp [wt,unequal] <;> omega

#print axioms same_slot
#print axioms charge
#print axioms clean
#print axioms cost

end CriticalRecords
