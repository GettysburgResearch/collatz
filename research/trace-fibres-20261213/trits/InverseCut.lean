import Mathlib.Data.Int.ModEq

/-!
Finite arithmetic used in TRITS and SPEED.
The entropy and limiting arguments are written proofs.
-/

namespace InverseCut

/-- After two copies separate at trit j they specify the slope
through m trits from precision j+m. -/
theorem slope {j m : ℕ} {d u v y : ℤ}
    (hd : Int.gcd (3 ^ m : ℤ) d = 1)
    (hu : (3 : ℤ) ^ j * (d * u) ≡ y [ZMOD (3 : ℤ) ^ (j + m)])
    (hv : (3 : ℤ) ^ j * (d * v) ≡ y [ZMOD (3 : ℤ) ^ (j + m)]) :
    u ≡ v [ZMOD (3 : ℤ) ^ m] := by
  have h := hu.trans hv.symm
  rw [pow_add] at h
  have hc := Int.ModEq.mul_left_cancel' (pow_ne_zero j (show (3 : ℤ) ≠ 0 by decide)) h
  have ht := Int.ModEq.cancel_left_div_gcd (Int.pow_pos (show (0 : ℤ) < 3 by decide)) hc
  simpa [hd] using ht

/-- Inverse gaps listed in reverse order, starting at the last one. -/
def code : List ℕ → ℕ
  | [] => 0
  | a :: l => 3 ^ l.length + 2 ^ a * code l

theorem odd {a : ℕ} {l : List ℕ} (h : 0 < a) :
    code (a :: l) % 2 = 1 := by
  obtain ⟨b, rfl⟩ := Nat.exists_eq_succ_of_ne_zero h.ne'
  have : 3 ^ l.length % 2 = 1 := by
    rw [Nat.pow_mod]
    simp
  rw [code, pow_succ, Nat.add_mod, Nat.mul_mod, Nat.mul_mod (2^b), this]
  simp

theorem expLe {a b u v : ℕ} (hu : u % 2 = 1)
    (h : 2 ^ a * u = 2 ^ b * v) : b ≤ a := by
  by_contra hba
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le (show a + 1 ≤ b by omega)
  rw [hk, pow_add, pow_succ, mul_assoc, mul_assoc] at h
  have he := Nat.eq_of_mul_eq_mul_left (show 0 < 2 ^ a by exact Nat.pow_pos (by decide)) h
  rw [he, Nat.mul_mod] at hu
  simp at hu

/-- Clock, numerator and length specify every gap. -/
theorem recover {l r : List ℕ} (hl : ∀ i ∈ l, 0 < i) (hr : ∀ i ∈ r, 0 < i)
    (hn : l.length = r.length) (hk : l.sum = r.sum)
    (hc : code l = code r) : l = r := by
  induction l generalizing r with
  | nil => simpa using hn.symm
  | cons a l ih =>
    cases r with
    | nil => simp at hn
    | cons b r =>
      simp only [List.length_cons, Nat.succ.injEq] at hn
      simp only [List.sum_cons] at hk
      rw [code, code, hn] at hc
      have e := Nat.add_left_cancel hc
      have hab : a = b := by
        cases l with
        | nil =>
          cases r with
          | nil => simpa using hk
          | cons => simp at hn
        | cons c l =>
          cases r with
          | nil => simp at hn
          | cons d r =>
            exact Nat.le_antisymm
              (expLe (odd (hr d (by simp))) e.symm)
              (expLe (odd (hl c (by simp))) e)
      subst b
      have htail := Nat.eq_of_mul_eq_mul_left (show 0 < 2 ^ a by exact Nat.pow_pos (by decide)) e
      rw [ih (fun i hi => hl i (List.mem_cons_of_mem _ hi))
             (fun i hi => hr i (List.mem_cons_of_mem _ hi)) hn
             (Nat.add_left_cancel hk) htail]

/-- At a record with threshold p/q below two, the allowed clock
interval [pL/q-(p/q-1), pL/q) has at most one integer. -/
theorem recordClock {p q L k t : ℕ} (hp : p < 2*q)
    (hk : q*k < p*L) (hk' : p*L + q ≤ q*k + p)
    (ht : q*t < p*L) (ht' : p*L + q ≤ q*t + p) : k = t := by
  have lower : ∀ x y : ℕ, x < y → q*x+q ≤ q*y :=
    fun x y h => by simpa [Nat.mul_add] using Nat.mul_le_mul_left q (Nat.succ_le_of_lt h)
  rcases lt_trichotomy k t with h | h | h
  · have := lower k t h
    omega
  · exact h
  · have := lower t k h
    omega

/-- For a fixed clock and root the index of the length-3^L cell
containing the numerator specifies the record word. -/
theorem recoverCell {l r : List ℕ} {y : ℕ}
    (hl : ∀ i ∈ l, 0 < i) (hr : ∀ i ∈ r, 0 < i)
    (hn : l.length = r.length) (hk : l.sum = r.sum)
    (hc : code l % (3^l.length) = y)
    (hd : code r % (3^r.length) = y)
    (hq : code l / (3^l.length) = code r / (3^r.length)) : l = r := by
  apply recover hl hr hn hk
  have j := Nat.mod_add_div (code l) (3^l.length)
  have k := Nat.mod_add_div (code r) (3^r.length)
  rw [hc,hq,hn] at j
  rw [hd] at k
  exact j.symm.trans k

#print axioms slope
#print axioms recover
#print axioms recordClock
#print axioms recoverCell

end InverseCut
