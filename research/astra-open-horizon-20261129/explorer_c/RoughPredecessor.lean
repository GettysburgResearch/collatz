import Std

namespace RoughPredecessor

def endpoint (T : Nat → Nat) : Nat → Nat → Nat
  | 0, x => x
  | t+1, x => T (endpoint T t x)

def grade (T : Nat → Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | t+1, x => grade T t x + endpoint T t x % 2

/-- Equality of both physical state and odd-departure count persists
    down every common future, including any subsequent first landing. -/
theorem counted_merger_persists (T : Nat → Nat) (x y t k : Nat)
    (hs : endpoint T t x = endpoint T t y)
    (hg : grade T t x = grade T t y) :
    endpoint T (t+k) x = endpoint T (t+k) y ∧
      grade T (t+k) x = grade T (t+k) y := by
  induction k with
  | zero => exact ⟨hs, hg⟩
  | succ k ih =>
    rcases ih with ⟨he, ho⟩
    change T (endpoint T (t+k) x) = T (endpoint T (t+k) y) ∧
      grade T (t+k) x + endpoint T (t+k) x % 2 =
      grade T (t+k) y + endpoint T (t+k) y % 2
    rw [he, ho]
    exact ⟨rfl, rfl⟩

/-- A short window cannot contain two distinct multiples of a large prime.
    This works for every common divisor, without a primality assumption. -/
theorem no_large_common_divisor {a b d H : Nat} (hab : a < b)
    (hs : b - a ≤ H) (hH : H < d) (ha : d ∣ a) (hb : d ∣ b) : False := by
  have hdiff : d ∣ b-a := Nat.dvd_sub hb ha
  have hle := Nat.le_of_dvd (Nat.sub_pos_of_lt hab) hdiff
  omega

/-- The two folded half-octaves are disjoint: a doubled source cannot
    coincide with a retained odd source. -/
theorem folded_images_disjoint (u v : Nat) (hv : v % 2 = 1) :
    2*u ≠ v := by omega

#print axioms counted_merger_persists
#print axioms no_large_common_divisor
#print axioms folded_images_disjoint

end RoughPredecessor
