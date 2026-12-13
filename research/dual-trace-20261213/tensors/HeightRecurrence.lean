import Std

/-! Finite arithmetic for HEIGHT_RECURRENCE.md. Includes backward
divisibility with any finite list of signed coefficients and the
two-date additive observation. The passage to a minimal annihilator
and the spectral conclusions are outside this file. -/

namespace HeightRecurrence

/-- Weighted higher terms of a polynomial in 2E. -/
def higher : List Int → (Nat → Int) → Nat → Int
  | [], _, _ => 0
  | c :: p, z, t => 2*(c*z (t+1) + higher p z (t+1))

theorem higher_div (p : List Int) (z : Nat → Int) (t m : Nat)
    (h : ∀ i, 1 ≤ i → i ≤ m → (2 : Int)^(m-i) ∣ z (t+i)) :
    (2 : Int)^m ∣ higher p z t := by
  induction p generalizing t m with
  | nil => simp [higher]
  | cons c p ih =>
    cases m with
    | zero => simp
    | succ m =>
      rw [higher, Int.pow_succ, Int.mul_comm ((2 : Int)^m)]
      apply Int.mul_dvd_mul_left
      apply Int.dvd_add
      · have h1 := h 1 (by omega) (by omega)
        simp only [Nat.add_sub_cancel] at h1
        exact Int.dvd_mul_of_dvd_right h1
      · apply ih
        intro i hi him
        have hi' := h (1+i) (by omega) (by omega)
        rw [← Nat.add_assoc, show m+1-(1+i) = m-i by omega] at hi'
        exact hi'

/-- In the note M = L-a-b+1. The signs of the higher coefficients
are absorbed into p. This version even allows arbitrary integer
values after the finite list used in the equations. -/
theorem backward (p : List Int) (z : Nat → Int) (c : Int) (M : Nat)
    (odd : Nat.Coprime 2 c.natAbs)
    (rel : ∀ t, t < M → c*z t = higher p z t) (m t : Nat) (mt : t+m ≤ M) :
    (2 : Int)^m ∣ z t := by
  induction m using Nat.strongRecOn generalizing t with
  | ind m ih =>
    by_cases h : m = 0
    · simp [h]
    have hd : (2 : Int)^m ∣ c*z t := by
      rw [rel t (by omega)]
      apply higher_div
      intro i hi him
      exact ih (m-i) (by omega) _ (by omega)
    rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow, Int.natAbs_mul] at hd
    rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow]
    exact (odd.pow_left _).dvd_of_dvd_mul_left hd

def step (x : Nat) : Nat :=
  if x % 2 = 0 then x/2 else (3*x+1)/2

theorem twice (a : Nat) :
    (a%2 = 0 ∧ 2*step a = a) ∨ (a%2 = 1 ∧ 2*step a = 3*a+1) := by
  unfold step
  split <;> omega

/-- A persistent two-pair identity requires common branch choices
unless the pairs themselves are the same. -/
theorem pairs (a b c d : Nat) (e : a+b = c+d)
    (es : step a + step b = step c + step d) :
    (a = c ∧ b = d) ∨ (a = d ∧ b = c) ∨
      (a%2 = b%2 ∧ a%2 = c%2 ∧ a%2 = d%2) := by
  rcases twice a with ⟨pa,ha⟩ | ⟨pa,ha⟩ <;>
    rcases twice b with ⟨pb,hb⟩ | ⟨pb,hb⟩ <;>
    rcases twice c with ⟨pc,hc⟩ | ⟨pc,hc⟩ <;>
    rcases twice d with ⟨pd,hd⟩ | ⟨pd,hd⟩ <;>
    first | solve | exact Or.inr (Or.inr ⟨pa.trans pb.symm, pa.trans pc.symm, pa.trans pd.symm⟩)
          | omega

/-- A nontrivial rectangle giving the same sums up to time n
forces congruence of the launches modulo 2^n. -/
theorem rectangle (a b c d : Nat → Nat) (n : Nat)
    (path : ∀ i, i < n →
      a (i+1) = step (a i) ∧ b (i+1) = step (b i) ∧
      c (i+1) = step (c i) ∧ d (i+1) = step (d i))
    (distinct : ∀ i, i < n → a i ≠ c i ∧ a i ≠ d i)
    (sums : ∀ i, i ≤ n → a i + b i = c i + d i) :
    2^n ∣ a 0 - c 0 := by
  suffices ∀ k i, k+i ≤ n → 2^k ∣ a i - c i from this n 0 (by omega)
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    intro i hi
    obtain ⟨pa,pb,pc,pd⟩ := path i (by omega)
    have es := sums (i+1) (by omega)
    rw [pa,pb,pc,pd] at es
    have par : a i%2 = c i%2 := by
      rcases pairs _ _ _ _ (sums i (by omega)) es with h|h|h
      · exact False.elim ((distinct i (by omega)).1 h.1)
      · exact False.elim ((distinct i (by omega)).2 h.1)
      · exact h.2.1
    have dv : 2^(k+1) ∣ 2*(step (a i)-step (c i)) := by
      rw [Nat.pow_succ', ← pa, ← pc]
      exact Nat.mul_dvd_mul_left _ (ih _ (by omega))
    by_cases p : a i % 2 = 0
    · have e : 2*(step (a i)-step (c i)) = a i-c i := by
        simp only [step, p, ← par, ↓reduceIte]
        omega
      rwa [e] at dv
    · have e : 2*(step (a i)-step (c i)) = 3*(a i-c i) := by
        simp only [step, ← par, p, ↓reduceIte]
        omega
      rw [e] at dv
      exact ((by decide : Nat.Coprime 2 3).pow_left _).dvd_of_dvd_mul_left dv

#print axioms backward
#print axioms rectangle

end HeightRecurrence
