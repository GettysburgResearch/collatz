import Std

/-!
Integer certificates for the parity series over two completions.

For the length-l prefix of suffix i the rational partial sum is
-carry i l / 3^(ones i l). The real limit is -P i / 2^i.
Theorem real_rate gives an error strictly below 2^(-k) after 5*(k+16)
digits. The residues at 2 are computed on those same rational partial sums.
The example is a binary word. No divergent ordinary trajectory is assumed.
-/

namespace Symbolic63.Series

/-- Prescribe 11011000. Then use 1 exactly when the magnitude is less than 2. -/
def choose (i p : Nat) : Nat :=
  if i < 8 then (if i = 0 ∨ i = 1 ∨ i = 3 ∨ i = 4 then 1 else 0)
  else if p < 2*2^i then 1 else 0

def P : Nat → Nat
  | 0 => 5
  | i+1 => if choose i (P i) = 1 then 3*P i - 2^i else P i

def bit (i : Nat) : Nat := choose i (P i)

def ones (i : Nat) : Nat → Nat
  | 0 => 0
  | l+1 => ones i l + bit (i+l)

def carry (i : Nat) : Nat → Nat
  | 0 => 0
  | l+1 => 3^(bit (i+l)) * carry i l + 2^l * bit (i+l)

theorem binary (i : Nat) : bit i = 0 ∨ bit i = 1 := by
  unfold bit choose
  split <;> split <;> omega

theorem positive (i : Nat) : 2^i ≤ P i := by
  by_cases hi : 8 ≤ i
  · induction hi with
    | refl => decide
    | @step i hi ih =>
      rw [P,Nat.pow_succ,choose,ite_eq_right (Nat.not_lt_of_ge hi)]
      split <;> split at * <;> omega
  · have : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 := by omega
    rcases this with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem bounds (i : Nat) (hi : 8 ≤ i) : 2*P i < 5*2^i := by
  induction hi with
  | refl => decide
  | @step i hi ih =>
    rw [P,Nat.pow_succ,choose,ite_eq_right (Nat.not_lt_of_ge hi)]
    split <;> split at * <;> omega

theorem step_identity (i : Nat) :
    P (i+1) + 2^i * bit i = 3^(bit i) * P i := by
  have := positive i
  rcases binary i with h|h
  · rw [h,P,show choose i (P i) = 0 from h]
    simp
  · rw [h,P,show choose i (P i) = 1 from h]
    simp
    omega

theorem step (i : Nat) (hi : 8 ≤ i) :
    (bit i = 1 ∧ P i < 2*2^i ∧ P (i+1) + 2^i = 3*P i) ∨
    (bit i = 0 ∧ 2*2^i ≤ P i ∧ P (i+1) = P i) := by
  have := positive i
  unfold bit choose
  rw [P,choose,ite_eq_right (Nat.not_lt_of_ge hi)]
  split <;> simp <;> omega

theorem residue (i : Nat) (hi : 7 ≤ i) : P i % 128 = 64 := by
  induction hi with
  | refl => decide
  | @step i hi ih =>
    have he : (2^i)%128 = 0 := by
      obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hi
      rw [Nat.pow_add]
      omega
    change P (i+1) % 128 = 64
    have h := step_identity i
    rcases binary i with hv|hv
    · rw [hv,Nat.mul_zero,Nat.pow_zero,Nat.one_mul] at h
      omega
    · rw [hv,Nat.mul_one,Nat.pow_one] at h
      omega

theorem four_ones (i : Nat) (hi : 8 ≤ i) :
    4 ≤ bit i + bit (i+1) + bit (i+2) + bit (i+3) + bit (i+4) := by
  have h := bounds i hi
  have h0 := step i hi
  have h1 := step (i+1) (by omega)
  have h2 := step (i+2) (by omega)
  have h3 := step (i+3) (by omega)
  have h4 := step (i+4) (by omega)
  rw [Nat.pow_add] at h1 h2 h3 h4
  rw [show i+1+1=i+2 by omega] at h1
  rw [show i+2+1=i+3 by omega] at h2
  rw [show i+3+1=i+4 by omega] at h3
  omega

theorem ones_mono (i a b : Nat) (hab : a ≤ b) : ones i a ≤ ones i b := by
  induction hab with
  | refl => omega
  | step _ ih =>
    rw [ones]
    omega

theorem ones_rate (i k : Nat) : 4*k ≤ ones i (8+5*k) := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [Nat.mul_succ 5]
    rw [show 8+(5*k+5) = 8+5*k+1+1+1+1+1 by omega,ones,ones,ones,ones,ones]
    simp only [Nat.add_assoc]
    have h := four_ones (i+(8+5*k)) (by omega)
    simp only [Nat.add_assoc] at h
    omega

theorem density (i l : Nat) : 4*((l-8)/5) ≤ ones i l := by
  by_cases hl : 8 ≤ l
  · exact Nat.le_trans (ones_rate i _) (ones_mono i _ _ (by omega))
  rw [show l-8=0 by omega]
  omega

theorem multiplier (i l : Nat) :
    2^l * 2^((l-8)/5) ≤ 4096*3^(ones i l) := by
  let k := (l-8)/5
  have hhi : l+k ≤ 12+6*k := by unfold k; omega
  have hon : 4*k ≤ ones i l := density i l
  rw [← Nat.pow_add]
  apply Nat.le_trans (Nat.pow_le_pow_right (n := 2) (by decide) hhi)
  rw [Nat.pow_add,Nat.pow_mul]
  have h1 : (2^6)^k ≤ (3^4)^k := Nat.pow_le_pow_left (by decide) k
  have h2 := Nat.pow_le_pow_right (n := 3) (by decide) hon
  rw [← Nat.pow_mul 3] at h1
  exact Nat.mul_le_mul_left 4096 (Nat.le_trans h1 h2)

theorem expansion (i l : Nat) :
    P (i+l) + 2^i * carry i l = 3^(ones i l) * P i := by
  induction l with
  | zero => simp [ones,carry]
  | succ l ih =>
    rw [carry,ones,Nat.pow_add,Nat.mul_add,
      show 2^i*(3^(bit (i+l))*carry i l) = 3^(bit (i+l))*(2^i*carry i l) by ac_rfl,
      show 2^i*(2^l*bit (i+l)) = 2^(i+l)*bit (i+l) by rw [Nat.pow_add]; ac_rfl,
      show 3^(ones i l)*3^(bit (i+l))*P i = 3^(bit (i+l))*(3^(ones i l)*P i) by ac_rfl,
      ← ih,Nat.mul_add,← step_identity,← Nat.add_assoc i l 1]
    omega

/-- Error certificate for all suffixes. Divide the first equality by
`2^i * 3^(ones i l)` and use the strict remainder bounds. -/
theorem real_rate (i k l : Nat) (hl : 5*(k+16) ≤ l) :
    P (i+l) + 2^i * carry i l = 3^(ones i l) * P i ∧
    0 < P (i+l) ∧ 2^k * P (i+l) < 2^i * 3^(ones i l) := by
  refine ⟨expansion i l, Nat.lt_of_lt_of_le (Nat.pow_pos (by decide)) (positive _), ?_⟩
  have h := multiplier i l
  have hk := Nat.pow_le_pow_right (n:=2) (by decide)
    (show k+14 ≤ (l-8)/5 by omega)
  rw [Nat.pow_add] at hk
  have hkl := Nat.mul_le_mul_left (2^l) hk
  rw [← Nat.mul_assoc] at hkl
  have hm : 2^l * 2^k * 3 ≤ 3^(ones i l) := by omega
  have hp : P (i+l) < 2^(i+l)*3 := by
    have := bounds (i+l) (by omega)
    have := positive (i+l)
    omega
  apply Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_left hp (Nat.pow_pos (by decide)))
  rw [Nat.pow_add,show 2^k * (2^i*2^l*3) = 2^i * (2^l * 2^k * 3) by ac_rfl]
  exact Nat.mul_le_mul_left _ hm

/-- The reduced denominator of the i-th real suffix value is 2^(i-6) after
the seventh digit. Distinct denominators suffice for injectivity on this tail. -/
theorem distinct (i j : Nat) (hi : 7 ≤ i) (hij : i < j) :
    2^j * P i ≠ 2^i * P j := by
  intro he
  have ri := residue i hi
  have rj := residue j (by omega)
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le (show i+1 ≤ j by omega)
  rw [Nat.pow_add,Nat.pow_succ,show 2^i*2*2^t*P i = 2^i*(2^t*(2*P i)) by ac_rfl] at he
  have hx := Nat.mul_left_cancel (Nat.pow_pos (by decide)) he
  rw [← hx,Nat.mul_mod,show (2*P i)%128 = 0 by omega,Nat.mul_zero] at rj
  omega

theorem same_prefix (i j l : Nat) (he : ∀ t, bit (i+t) = bit (j+t)) :
    ones i l = ones j l ∧ carry i l = carry j l := by
  induction l with
  | zero => simp [ones,carry]
  | succ l ih => simp [ones,carry,ih.1,ih.2,he]

private theorem under_one (i j l : Nat) (hl : 5*(i+j+16) ≤ l) :
    2^j * P (i+l) < 3^(ones i l) := by
  have h := (real_rate i (i+j) l hl).2.2
  rw [Nat.pow_add,Nat.mul_assoc] at h
  exact Nat.lt_of_mul_lt_mul_left h

private theorem quotient_unique (m a b r s c : Nat)
    (hr : r < m) (hs : s < m) (ha : r+c = m*a) (hb : s+c = m*b) : a = b := by
  rcases Nat.lt_trichotomy a b with h|h|h
  · have hx := Nat.mul_le_mul_left m (show a+1 ≤ b from h)
    rw [Nat.mul_succ] at hx
    omega
  · exact h
  · have hx := Nat.mul_le_mul_left m (show b+1 ≤ a from h)
    rw [Nat.mul_succ] at hx
    omega

theorem no_equal_suffixes (i j : Nat) (hi : 7 ≤ i) (hij : i < j) :
    ¬ ∀ t, bit (i+t) = bit (j+t) := by
  intro he
  let l := 5*(i+j+16)
  obtain ⟨hm,hc⟩ := same_prefix i j l he
  have h1 := under_one i j l (by unfold l; omega)
  have h2 := under_one j i l (by unfold l; omega)
  have hi' := congrArg (2^j * ·) (expansion i l)
  have hj' := congrArg (2^i * ·) (expansion j l)
  change 2^j * (P (i+l) + 2^i * carry i l) = 2^j * (3^(ones i l) * P i) at hi'
  change 2^i * (P (j+l) + 2^j * carry j l) = 2^i * (3^(ones j l) * P j) at hj'
  rw [Nat.mul_add,hm,hc,
    show 2^j*(2^i*carry j l) = 2^i*(2^j*carry j l) from Nat.mul_left_comm _ _ _,
    show 2^j*(3^(ones j l)*P i) = 3^(ones j l)*(2^j*P i) from Nat.mul_left_comm _ _ _] at hi'
  rw [Nat.mul_add,show 2^i*(3^(ones j l)*P j) = 3^(ones j l)*(2^i*P j) from Nat.mul_left_comm _ _ _] at hj'
  rw [hm] at h1
  exact distinct i j hi hij (quotient_unique _ _ _ _ _ _ h1 h2 hi' hj')

/-- The word is not ultimately periodic. -/
theorem aperiodic (n d : Nat) (hd : 0 < d) :
    ¬ ∀ t, n ≤ t → bit (t+d) = bit t := by
  intro h
  apply no_equal_suffixes (n+7) (n+7+d) (by omega) (by omega)
  intro t
  rw [show n+7+d+t = n+7+t+d by omega,h _ (by omega)]

theorem prefix_bits :
    [bit 0,bit 1,bit 2,bit 3,bit 4,bit 5,bit 6,bit 7] = [1,1,0,1,1,0,0,0] := by decide

/-- At both nonempty prefixes of lengths 3 and 6 the real value is -5.
The next real value is -5/2, despite -5 being odd. -/
theorem repeated :
    P 0 = 5 ∧ P 3 = 2^3*5 ∧ P 6 = 2^6*5 ∧ bit 6 = 0 ∧
    2*P 7 = 2^7*5 ∧ 4*P 8 = 2^8*5 := by decide

theorem odd_power (h : Nat) : 3^h % 2 = 1 := by
  induction h with
  | zero => decide
  | succ h ih => rw [Nat.pow_succ]; omega

/-- All partial sums from length 7 onward agree with -5 mod 64,
but disagree mod 128. The common denominator 3^h is odd. -/
theorem disagreement (l : Nat) (hl : 7 ≤ l) :
    3^(ones 0 l) % 2 = 1 ∧
    carry 0 l % 64 = (3^(ones 0 l)*5) % 64 ∧
    carry 0 l % 128 ≠ (3^(ones 0 l)*5) % 128 := by
  have he := expansion 0 l
  rw [Nat.zero_add,Nat.pow_zero,Nat.one_mul,show P 0 = 5 by decide] at he
  have hr := residue l hl
  exact ⟨odd_power _, by omega, by omega⟩

/-- Extending a prefix preserves the residue of its rational partial sum at 2. -/
theorem compatibility (i l k : Nat) :
    ones i (l+k) = ones i l + ones (i+l) k ∧
    carry i (l+k) = 3^(ones (i+l) k)*carry i l + 2^l*carry (i+l) k := by
  induction k with
  | zero => simp [carry,ones]
  | succ k ih =>
    rw [← Nat.add_assoc l k 1,ones,ones,ih.1,carry,carry,ih.2,
      ← Nat.add_assoc i l k,Nat.pow_add,Nat.pow_add,Nat.mul_add,Nat.mul_add]
    constructor <;> ac_rfl

#print axioms real_rate
#print axioms density
#print axioms aperiodic
#print axioms repeated
#print axioms disagreement
#print axioms compatibility

end Symbolic63.Series
