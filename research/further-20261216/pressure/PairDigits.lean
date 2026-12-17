import TripleDigits

/-! Auxiliary finite digit checks for FOUR.md. -/
namespace Collatz.PairDigits
open Collatz.TripleDigits

def test (i p : Nat) : Bool :=
  let a := p % 256
  let b := p / 256
  decide (a < 256 ∧ b < 256 ∧ grade 8 a = 4 ∧ grade 8 b = 4 ∧
    (digit 8 a + digit 8 b) % 256 = i)

def verify : Nat → List Nat → Bool
  | _, [] => true
  | i, p::ps => test i p && verify (i+1) ps

def witness : List Nat :=
  [14893, 58395, 28943, 47150, 13071, 50711, 23575, 39219, 11047, 50731,
   26127, 39447, 14619, 54299, 19995, 45335, 7710, 52277, 27165, 38415,
   15375, 51479, 19215, 42519, 7695, 51499, 26895, 39453, 21843, 50447,
   30766, 46107, 3855, 57883, 22835, 39183, 11549, 52251, 23063, 43287,
   13621, 53561, 28951, 43307, 13079, 53787, 22031, 42255, 14631, 54311,
   26135, 36123, 14863, 58413, 23069, 44059, 11822, 49959, 29723, 38423,
   15383, 59443, 22799, 45595, 7703, 54317, 26903, 46119, 11803, 50455,
   26923, 34599, 5903, 61470, 25871, 39191, 11023, 58419, 19739, 39211,
   6939, 61455, 27675, 38159, 21319, 50461, 22039, 42263, 7439, 59407,
   29211, 36367, 14871, 55326, 29735, 58443, 13607, 57627, 18215, 45607,
   13839, 55311, 22807, 42269, 11815, 58383, 22827, 44077, 14877, 53531,
   21775, 47134, 5911, 52275, 25879, 45613, 14607, 54287, 19983, 47119,
   11051, 61463, 44171, 38167, 21331, 49935, 29223, 45339, 7447, 59415,
   25885, 36375, 11547, 51483, 27693, 46095, 13619, 57871, 30750, 34575,
   13847, 52239, 29229, 41743, 7453, 58391, 30735, 35611, 23117, 53775,
   21783, 43291, 10023, 50727, 28955, 36111, 14615, 54295, 19991, 44047,
   14635, 58397, 29711, 45351, 13583, 49943, 18191, 45583, 11559, 51495,
   25359, 38427, 11791, 51727, 19227, 46103, 7707, 57879, 26907, 37647,
   22087, 52247, 19727, 41751, 6927, 52267, 27663, 39195, 21845, 53783,
   28967, 43535, 13095, 57885, 29199, 39951, 22855, 52253, 22043, 44055,
   14649, 57615, 29719, 44075, 13591, 53789, 21263, 45591, 15399, 51507,
   25367, 36125, 11799, 53519, 22811, 44061, 11819, 50471, 27151, 37655,
   9999, 50703, 23567, 45597, 6935, 52281, 27671, 39439, 11035, 51741,
   27691, 45327, 13107, 61467, 29207, 39959, 11535, 51471, 19741, 42511,
   7451, 57623, 27677, 36379, 21831, 57643, 21271, 43549, 15411, 54325,
   29213, 35599, 13851, 53527, 23055, 43279]

private theorem extract {j : Nat} (ps : List Nat) (i : Nat)
    (ok : verify i ps = true) (h : i ≤ j) (h' : j < i + ps.length) :
    ∃ a b : Nat, a < 256 ∧ b < 256 ∧ grade 8 a = 4 ∧ grade 8 b = 4 ∧
      (digit 8 a + digit 8 b) % 256 = j := by
  induction ps generalizing i with
  | nil => simp at h'; omega
  | cons p ps ih =>
    rw [verify, Bool.and_eq_true] at ok
    by_cases eq : i = j
    · subst j
      have t := ok.1
      simp only [test, decide_eq_true_eq] at t
      exact ⟨_,_,t⟩
    · simp only [List.length_cons] at h'
      apply ih (i+1) ok.2 <;> omega

set_option maxRecDepth 10000 in
set_option maxHeartbeats 3000000 in
theorem sum_pair (j : Nat) (h : j < 256) :
    ∃ a b : Nat, a < 256 ∧ b < 256 ∧ grade 8 a = 4 ∧ grade 8 b = 4 ∧
      (digit 8 a + digit 8 b) % 256 = j :=
  extract witness 0 (by decide +kernel) (Nat.zero_le j)
    (by have hw : witness.length = 256 := by decide +kernel
        omega)

theorem single_digits :
    grade 8 240 = 4 ∧ digit 8 240 = 65 ∧
    grade 8 15 = 4 ∧ digit 8 15 = 1040 ∧
    grade 9 504 = 6 ∧ digit 9 504 = 665 ∧
    grade 9 95 = 6 ∧ digit 9 95 = 4348 := by
  decide +kernel

#print axioms sum_pair
#print axioms single_digits
end Collatz.PairDigits
