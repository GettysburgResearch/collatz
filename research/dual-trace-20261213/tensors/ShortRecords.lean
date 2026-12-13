import Std

/-! Three finite steps in SHORT_RECORDS.md. All quantities in the
recurrence comparison have a common integral denominator. The Hankel,
root separation and asymptotic arguments are outside this file. -/

namespace ShortRecords

/-- A positive number of binary divisions at each odd departure. -/
def path (x : Nat) : List Nat → Prop
  | [] => True
  | a :: rest => ∃ y, 1 ≤ a ∧ 2^a*y = 3*x+1 ∧ path y rest

/-- A shared valuation word determines the low binary digits. -/
theorem shared (w : List Nat) (x x' : Nat) (px : path x w) (py : path x' w) :
    2^w.length ∣ x - x' := by
  induction w generalizing x x' with
  | nil => simp
  | cons a w ih =>
    obtain ⟨y, ha, hxy, pw⟩ := px
    obtain ⟨y', _, hxy', pw'⟩ := py
    have d : 2^(a+w.length) ∣ 2^a * (y - y') := by
      rw [Nat.pow_add]
      exact Nat.mul_dvd_mul_left _ (ih _ _ pw pw')
    rw [Nat.mul_sub, hxy, hxy', Nat.add_sub_add_right, ← Nat.mul_sub] at d
    exact (Nat.Coprime.pow_left _ (by decide : Nat.Coprime 2 3)).dvd_of_dvd_mul_left
      (Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega : w.length + 1 ≤ a+w.length)) d)

/-- Action of a list of coefficients, in order of increasing degree. -/
def act : List Int → (Nat → Int) → Nat → Int
  | [], _, _ => 0
  | a :: p, z, j => a*z j + act p z (j+1)

def mass : List Int → Nat
  | [] => 0
  | a :: p => a.natAbs + mass p

theorem comparison (p : List Int) (z w : Nat → Int) (j : Nat) (b d : Int)
    (ε : Nat) (close : ∀ i, j ≤ i → i < j+p.length →
        (b*z i-d*w i).natAbs ≤ ε) :
    (b*act p z j-d*act p w j).natAbs ≤ mass p * ε := by
  induction p generalizing j with
  | nil => simp [act, mass]
  | cons a p ih =>
    have h0 := close j (by omega) (by simp)
    have h1 := ih (j+1) (by
      intro i hi hi'
      exact close i (by omega) (by simp only [List.length_cons]; omega))
    have he : b*act (a::p) z j - d*act (a::p) w j =
        a*(b*z j-d*w j) + (b*act p z (j+1)-d*act p w (j+1)) := by
      simp only [act]
      grind
    rw [he, mass, Nat.add_mul]
    refine Nat.le_trans (Int.natAbs_add_le _ _) (Nat.add_le_add ?_ h1)
    rw [Int.natAbs_mul]
    exact Nat.mul_le_mul_left _ h0

/-- A recurrence on the integers also bounds its value on the
approximating sequence. Take w to be the cleared geometric samples. -/
theorem recurrence (p : List Int) (z w : Nat → Int) (j : Nat) (b d : Int)
    (ε : Nat) (close : ∀ i, j ≤ i → i < j+p.length →
        (b*z i-d*w i).natAbs ≤ ε)
    (annihilates : act p z j = 0) :
    d.natAbs * (act p w j).natAbs ≤ mass p * ε := by
  have h := comparison p z w j b d ε close
  simpa [annihilates, Int.natAbs_mul] using h

/-- A product of shift differences, defined without polynomial
coefficient expansion. -/
def filtered : List Nat → (Nat → Int) → Nat → Int
  | [], z, j => z j
  | d :: rest, z, j => filtered rest z (j+d) - filtered rest z j

/-- The cumulative error from an h-factor filter is at most
two to the power h times the pointwise error. -/
theorem filter_bound (ds : List Nat) (z w : Nat → Int) (j ε : Nat)
    (close : ∀ i, j ≤ i → i ≤ j+ds.sum → (z i-w i).natAbs ≤ ε) :
    (filtered ds z j-filtered ds w j).natAbs ≤ 2^ds.length * ε := by
  induction ds generalizing j with
  | nil => simpa [filtered] using close j (Nat.le_refl _) (by simp)
  | cons d rest ih =>
    simp only [List.sum_cons] at close
    have h1 := ih (j+d) (by
      intro i lo hi
      exact close i (by omega) (by omega))
    have h2 := ih j (by
      intro i lo hi
      exact close i lo (by omega))
    have he : filtered (d::rest) z j-filtered (d::rest) w j =
        (filtered rest z (j+d)-filtered rest w (j+d))-
          (filtered rest z j-filtered rest w j) := by
      simp only [filtered]
      omega
    rw [he, List.length_cons, Nat.pow_succ', Nat.mul_assoc, Nat.two_mul]
    exact Nat.le_trans (Int.natAbs_sub_le _ _) (Nat.add_le_add h1 h2)

#print axioms shared
#print axioms recurrence
#print axioms filter_bound

end ShortRecords
