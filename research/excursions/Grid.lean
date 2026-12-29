import Std

/-!
Finite lemmas for Grid and Scan. The integer variable n represents n/b,
with b an odd nominal denominator. The transfer relation 'throughOdd'
reduces the nominal denominator 3*d to d on one odd step.
No density, estimate or asymptotic law is assumed or formalized.
-/
namespace Collatz.Grid

def step (b n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3*n+b) / 2

def tape (b : Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | k+1, n => (n % 2) :: tape b k (step b n)

theorem cancelThree (k d : Nat) : 2^k ∣ 3*d ↔ 2^k ∣ d := by
  induction k generalizing d with
  | zero => simp
  | succ k ih =>
    rw [Nat.pow_succ']
    by_cases h : 2 ∣ d
    · obtain ⟨e, rfl⟩ := h
      rw [show 3*(2*e) = 2*(3*e) by omega,
          Nat.mul_dvd_mul_iff_left (by decide : 0 < 2),
          Nat.mul_dvd_mul_iff_left (by decide : 0 < 2), ih]
    · have l : ¬ 2 ∣ 3*d := by omega
      exact iff_of_false (fun h' => l (Nat.dvd_trans (Nat.dvd_mul_right _ _) h'))
        (fun h' => h (Nat.dvd_trans (Nat.dvd_mul_right _ _) h'))

theorem difference (b k x d : Nat) :
    tape b k x = tape b k (x+d) ↔ 2^k ∣ d := by
  induction k generalizing x d with
  | zero => simp [tape]
  | succ k ih =>
    simp only [tape, List.cons.injEq, Nat.pow_succ']
    by_cases h : 2 ∣ d
    · obtain ⟨e, rfl⟩ := h
      have p : (x+2*e)%2 = x%2 := by omega
      rw [p, Nat.mul_dvd_mul_iff_left (by decide : 0 < 2)]
      by_cases hx : x % 2 = 0
      · have next : step b (x+2*e) = step b x + e := by
          simp only [step, p, hx, if_true]
          omega
        rw [next, ih]; simp
      · have next : step b (x+2*e) = step b x + 3*e := by
          simp only [step, p, if_neg hx]
          omega
        rw [next, ih, cancelThree]; simp
    · have p : x%2 ≠ (x+d)%2 := by omega
      exact iff_of_false (fun h' => p h'.1)
        (fun h' => h (Nat.dvd_trans (Nat.dvd_mul_right _ _) h'))

theorem unique {b k x y : Nat} (hx : x < 2^k) (hy : y < 2^k)
    (h : tape b k x = tape b k y) : x = y := by
  have ordered {u v : Nat} (huv : u ≤ v) (hv : v < 2^k)
      (eq : tape b k u = tape b k v) : u = v := by
    have hd : 2^k ∣ v-u := (difference b k u (v-u)).mp (by
      rw [Nat.add_sub_of_le huv]; exact eq)
    have := Nat.eq_zero_of_dvd_of_lt hd (by omega)
    omega
  rcases Nat.le_total x y with hxy | hxy
  · exact ordered hxy hy h
  · exact (ordered hxy hx h.symm).symm

def phase : Nat → Nat → List Nat
  | 0, _ => []
  | k+1, a => a :: phase k (1-a)

theorem phases {b : Nat} (hb : b % 2 = 1) (k : Nat) :
    tape b k b = phase k 1 ∧ tape b k (2*b) = phase k 0 := by
  have a : step b b = 2*b := by unfold step; split <;> omega
  have c : step b (2*b) = b := by unfold step; split <;> omega
  induction k with
  | zero => simp [tape, phase]
  | succ k ih =>
    have e : (2*b)%2 = 0 := by omega
    simp only [tape, phase, hb, a, c, e, ih.1, ih.2]
    decide +revert

theorem alternating {b k x : Nat} (hb : b % 2 = 1)
    (h : 2*b < 2^k) (hx : x < 2^k) :
    (tape b k x = phase k 1 ∨ tape b k x = phase k 0) ↔ x = b ∨ x = 2*b := by
  rw [← (phases hb k).1, ← (phases hb k).2]
  constructor
  · rintro (u | v)
    · exact Or.inl (unique hx (by omega) u)
    · exact Or.inr (unique hx h v)
  · rintro (rfl | rfl) <;> simp

def throughOdd (d : Nat) : Nat → Nat → Nat → Prop
  | 0, n, v => n % 2 = 1 ∧ step (3*d) n = 3*v
  | r+1, n, v => n % 2 = 0 ∧ throughOdd d r (n/2) v

theorem inverse {d : Nat} (hd : d % 2 = 1) (r n v : Nat) :
    throughOdd d r n v ↔ d < 2*v ∧ n = 2^r * (2*v-d) := by
  induction r generalizing n with
  | zero =>
    simp only [throughOdd, step, Nat.pow_zero, Nat.one_mul]
    split <;> omega
  | succ r ih =>
    rw [throughOdd, ih, Nat.pow_succ', Nat.mul_assoc]
    omega

#print axioms difference
#print axioms alternating
#print axioms inverse

/-!
After the first phase mark, clearing the denominator at the second
date gives a numerator p * (3^v * u) + n with n < p. Its modulus is
p * 2^r. This proves the exact carry and cutoff test in Overlaps §2.
-/

theorem cancelThreePower (r v u : Nat) : 2^r ∣ 3^v*u ↔ 2^r ∣ u := by
  induction v with
  | zero => simp
  | succ v ih => rw [Nat.pow_succ', Nat.mul_assoc, cancelThree, ih]

theorem overlap {p n a : Nat} (hn : n < p) (ha : a ≤ p) (r v u : Nat) :
    (p * (3^v * u) + n) % (p * 2^r) < a ↔ 2^r ∣ u ∧ n < a := by
  have hp : 0 < p := by omega
  rw [← cancelThreePower r v u]
  constructor
  · intro h
    have e := Nat.mod_add_div (p * (3^v*u) + n) (p * 2^r)
    rw [Nat.mul_assoc p (2^r)] at e
    have ed := congrArg (fun z : Nat => z / p) e
    dsimp only at ed
    rw [Nat.add_mul_div_left _ _ hp, Nat.mul_add_div hp,
        Nat.div_eq_of_lt (Nat.lt_of_lt_of_le h ha),
        Nat.div_eq_of_lt hn, Nat.zero_add, Nat.add_zero] at ed
    constructor
    · exact ⟨_, ed.symm⟩
    · rw [ed] at e
      omega
  · rintro ⟨⟨z,hz⟩, h⟩
    have hl : p ≤ p * 2^r := Nat.le_mul_of_pos_right p (Nat.pow_pos (by decide))
    rw [hz, ← Nat.mul_assoc, Nat.mul_add_mod,
        Nat.mod_eq_of_lt (Nat.lt_of_lt_of_le hn hl)]
    exact h

#print axioms overlap

end Collatz.Grid
