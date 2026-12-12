import Words
import Mathlib.Tactic.LinearCombination

/-! Integer identities for every finite horizon, with the multipliers
supplied in order of use. They can vary arbitrarily with time. -/
namespace OrdinaryDescent.Trit

def code (Q : ℤ) (m d : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | i + 1 => m i * code Q m d i + Q ^ i * d i

def scale (m : ℕ → ℤ) : ℕ → ℤ
  | 0 => 1
  | i + 1 => m i * scale m i

variable {Q : ℤ} {m d f x z : ℕ → ℤ}

theorem transport (n : ℕ)
    (h : ∀ i < n, Q * x (i+1) = m i * x i + d i) :
    Q^n * x n = scale m n * x 0 + code Q m d n := by
  induction n with
  | zero => simp [code, scale]
  | succ n ih =>
    have t := ih (fun i hi => h i (by omega))
    rw [pow_succ,mul_assoc,h n (by omega),scale,code]
    rw [show Q^n * (m n * x n + d n) = m n * (Q^n * x n) + Q^n * d n by ring,t]
    ring

/-- Affine response to all digits of the initial state above the
observed cylinder, as in STATIONARY (5). -/
theorem cylinder (n : ℕ) (a b c : ℤ)
    (h : scale m n * a + code Q m d n = Q^n * b) :
    scale m n * (a + Q^n * c) + code Q m d n =
      Q^n * (scale m n * c + b) := by
  rw [show scale m n * (a + Q^n * c) + code Q m d n =
    Q^n * (scale m n * c) + (scale m n * a + code Q m d n) by ring, h]
  ring

theorem cancel_unit {a b u k v : ℤ} (hinv : u*v ≡ 1 [ZMOD k])
    (h : u*a ≡ u*b [ZMOD k]) : a ≡ b [ZMOD k] := by
  have hh := h.mul_left v
  rw [← mul_assoc,← mul_assoc,mul_comm v u] at hh
  simpa using ((hinv.mul_right a).symm.trans (hh.trans (hinv.mul_right b)))

theorem binary_inverse (r l : ℕ) :
    ∃ v : ℤ, (3:ℤ)^r*v ≡ 1 [ZMOD 2^l] := by
  simpa using Int.mod_coprime ((show Nat.Coprime 3 2 by decide).pow r l)

theorem ternary_inverse (l r : ℕ) :
    ∃ v : ℤ, (2:ℤ)^l*v ≡ 1 [ZMOD 3^r] := by
  simpa using Int.mod_coprime ((show Nat.Coprime 2 3 by decide).pow l r)

/-- Separation after the entire emission history is specified.
The digits may already have their observed emissions subtracted. -/
theorem recover (n : ℕ)
    (hm : ∀ i < n, m i ≠ 0)
    (hinv : ∀ i < n, ∃ v : ℤ, Q*v ≡ 1 [ZMOD m i])
    (sep : ∀ i < n, d i ≡ f i [ZMOD m i] → d i = f i)
    (he : code Q m d n = code Q m f n) :
    ∀ i < n, d i = f i := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [code,code] at he
    have hmod : Q^n * d n ≡ Q^n * f n [ZMOD m n] := by
      calc
        _ ≡ m n * code Q m d n + Q^n*d n [ZMOD m n] := by simp
        _ = m n * code Q m f n + Q^n*f n := he
        _ ≡ Q^n*f n [ZMOD m n] := by simp
    obtain ⟨v,hv⟩ := hinv n (by omega)
    have hu := hv.pow n
    rw [mul_pow,one_pow] at hu
    have hn := sep n (by omega) (cancel_unit hu hmod)
    rw [hn] at he
    have hh := mul_left_cancel₀ (hm n (by omega)) (add_right_cancel he)
    intro i hi
    by_cases ht : i=n
    · exact ht ▸ hn
    exact ih (fun j h => hm j (by omega)) (fun j h => hinv j (by omega))
      (fun j h => sep j (by omega)) hh i (by omega)

/-- Different binary histories over the same observations and actions
give different translation numerators, even for nonconstant lengths. -/
theorem recover_words (r n : ℕ) (u v : ℕ → List Bool)
    (hlen : ∀ i < n, (u i).length = (v i).length)
    (hw : ∀ i < n, ones (u i) = ones (v i))
    (hs : ∀ i < n, m i = 2 ^ (u i).length)
    (he : code (3^r) m (fun i => num (u i) - z i) n =
          code (3^r) m (fun i => num (v i) - z i) n) :
    ∀ i < n, u i = v i := by
  have hh := recover n (fun i hi => by rw [hs i hi]; exact pow_ne_zero _ (by decide))
    (fun i hi => by rw [hs i hi]; exact binary_inverse r _) (by
      intro i hi ht
      rw [hs i hi] at ht
      have ht' := ht.add_right (z i)
      simp only [sub_add_cancel] at ht'
      rw [separate_words (u i) (v i) (hlen i hi) (hw i hi) ht']) he
  intro i hi
  have hu := sub_left_inj.mp (hh i hi)
  apply separate_words _ _ (hlen i hi) (hw i hi)
  rw [hu]

/-- The shifted edits telescope for *every* finite history, including
the two boundary terms. Here e 0 is the fictitious initial edit. -/
theorem corrected (n : ℕ) (e a : ℕ → ℤ) (h0 : x 0 = 0)
    (h : ∀ i < n, Q * x (i+1) = m i * x i + d i - z i) :
    code Q m (fun i => d i + a i + Q * e (i+1)) n + scale m n * e 0 =
    code Q m (fun i => z i + a i + m i * e i) n + Q^n * (x n + e n) := by
  induction n with
  | zero => simp [code,scale,h0]
  | succ n ih =>
    have t := ih (fun i hi => h i (by omega))
    simp only [code,scale,pow_succ]
    have h' := h n (by omega)
    linear_combination m n * t - Q^n * h'

/-- INVERSE (4) at precision n, clearing all binary denominators. -/
theorem corrected_mod (n : ℕ) (e a : ℕ → ℤ) (h0 : x 0 = 0)
    (h : ∀ i < n, Q * x (i+1) = m i * x i + d i - z i) :
    code Q m (fun i => d i + a i + Q * e (i+1)) n + scale m n * e 0 ≡
    code Q m (fun i => z i + a i + m i * e i) n [ZMOD Q^n] := by
  rw [corrected n e a h0 h]
  simp

#print axioms transport
#print axioms cylinder
#print axioms recover
#print axioms recover_words
#print axioms corrected_mod
end OrdinaryDescent.Trit

namespace OrdinaryDescent.Trit

/-- At the next date the output digit is correct exactly for one
residue of the new emitted digit. This keeps the incoming carry. -/
theorem next_digit {P Q u C k : ℤ} {n : ℕ} (hq : Q ≠ 0)
    (h : P * u = C + Q^n*k) (m w b : ℤ) :
    (m*P*(u+Q^n*b) ≡ m*C+Q^n*w [ZMOD Q^(n+1)]) ↔
      m*P*b + m*k ≡ w [ZMOD Q] := by
  have e : m*P*(u+Q^n*b) = m*C+Q^n*(m*P*b+m*k) := by
    rw [mul_assoc m, mul_add P, h]
    ring
  rw [e,pow_succ]
  exact ⟨fun hh => Int.ModEq.mul_left_cancel' (pow_ne_zero n hq)
    (Int.ModEq.add_left_cancel' _ hh),fun hh => (hh.mul_left').add_left _⟩

/-- The residue determining the output digit permutes when the target
digit b varies through the whole next alphabet. -/
theorem permutes (m k : ℤ) (r l : ℕ) (b c : ℤ) :
    ((2:ℤ)^l*b + m*k ≡ 2^l*c + m*k [ZMOD 3^r]) ↔
      b ≡ c [ZMOD 3^r] := by
  obtain ⟨_,hu⟩ := ternary_inverse l r
  exact ⟨fun h => cancel_unit hu (Int.ModEq.add_right_cancel' _ h),
    fun h => (h.mul_left _).add_right _⟩

#print axioms next_digit
#print axioms permutes
end OrdinaryDescent.Trit
