import Mathlib.Data.Nat.Log
import Mathlib.Data.Nat.Bits
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
The physical transfer in §3 of RUNS.md. Indices of `flatTop` are bit
positions. The upper bit in the differing pair for `change z j` is bit j+1.
The result compares every bit above the second bit of the moving high part.
-/

namespace Runs

def bitAt (z j : ℕ) := z / 2 ^ j % 2

def change (z j : ℕ) : Prop := bitAt z j ≠ bitAt z (j+1)

def flatTop (z b v : ℕ) : Prop :=
  b < v ∧ (∀ j, b ≤ j → j < v → bitAt z j = bitAt z b) ∧
       bitAt z v ≠ bitAt z b

def near (z v k B : ℕ) : Prop :=
  ∃ d : ℕ, 0 < d ∧ d ≤ B ∧ (z = k * 2 ^ v + d ∨ z + d = k * 2 ^ v)

private theorem divPow_add (z a b : ℕ) :
    z / 2 ^ (a+b) = z / 2 ^ a / 2 ^ b := by
  rw [Nat.div_div_eq_div_mul, pow_add]

private theorem bits_const {z r c : ℕ} (h : ∀ j < r, bitAt z j = c) :
    z + c = 2 ^ r * (z / 2 ^ r + c) := by
  induction r with
  | zero => simp
  | succ r ih =>
    have e := ih fun j hj => h j (by omega)
    have hr := h r (by omega)
    unfold bitAt at hr
    have eq : z / 2 ^ r + c = 2 * (z / 2 ^ (r+1) + c) := by
      rw [divPow_add]
      norm_num
      omega
    rw [e, eq, pow_succ, mul_assoc]

private theorem near_of_flat {z b v : ℕ} (hz : z % 2 = 1) (hf : flatTop z b v) :
    ∃ k, k % 2 = 1 ∧ near z v k (2 ^ b) := by
  rcases hf with ⟨hb, hc, hd⟩
  let c := bitAt z b
  have h : ∀ j < v-b, bitAt (z / 2 ^ b) j = c := by
    intro j hj
    have e := hc (b+j) (by omega) (by omega)
    unfold bitAt at *
    rwa [divPow_add] at e
  have low := bits_const h
  let k := z / 2 ^ v + c
  have hsum : b + (v-b) = v := by omega
  have e : z / 2 ^ b + c = 2 ^ (v-b) * k := by
    unfold k
    rw [← divPow_add, hsum] at low
    exact low
  have hk : k % 2 = 1 := by
    unfold k c
    unfold bitAt at *
    omega
  refine ⟨k, hk, ?_⟩
  have e' : z + 2 ^ b * c = k * 2 ^ v + z % 2 ^ b := by
    calc
      _ = 2 ^ b * (z / 2 ^ b + c) + z % 2 ^ b := by
        rw [mul_add, add_right_comm, Nat.div_add_mod]
      _ = _ := by
        rw [e, ← mul_assoc, ← pow_add, hsum, mul_comm]
  have hrem := Nat.mod_lt z (show 0 < 2 ^ b by exact pow_pos (by decide) _)
  rcases Nat.mod_two_eq_zero_or_one (z / 2 ^ b) with hc0 | hc1
  · have hcz : c = 0 := hc0
    rw [hcz, mul_zero, add_zero] at e'
    have hpos : 0 < z % 2 ^ b := by
      have even : 2 ∣ k * 2 ^ v :=
        dvd_mul_of_dvd_right (dvd_pow_self _ (by omega)) _
      obtain ⟨n, hn⟩ := even
      omega
    exact ⟨_, hpos, hrem.le, Or.inl e'⟩
  · have hco : c = 1 := hc1
    rw [hco, mul_one] at e'
    exact ⟨2 ^ b - z % 2 ^ b, by omega, by omega, Or.inr (by omega)⟩

private theorem scale_near {z v k B : ℕ} (a : ℕ) (h : near z v k B) :
    near (2 ^ a * z) (a+v) k (2 ^ a * B) := by
  obtain ⟨d, hd, hdB, eq⟩ := h
  refine ⟨2 ^ a * d, Nat.mul_pos (pow_pos (by decide) _) hd, Nat.mul_le_mul_left _ hdB, ?_⟩
  rw [pow_add]
  rcases eq with h | h
  · left
    rw [h]
    ring
  · right
    rw [← mul_add, h]
    ring

private theorem small_divisor {z v k d a : ℕ} (hd : 0 < d) (hD : d < 2 ^ v)
    (hdiv : 2 ^ a ∣ z) (he : z = k * 2 ^ v + d ∨ z + d = k * 2 ^ v) :
    2 ^ a ≤ d := by
  have aux : ∀ p, p ∣ z → p ∣ 2 ^ v → p ≤ d := by
    intro p h1 h2
    apply Nat.le_of_dvd hd
    have h3 := dvd_mul_of_dvd_right h2 k
    rcases he with e | e
    · exact (Nat.dvd_add_iff_right h3).mpr (e ▸ h1)
    · exact (Nat.dvd_add_iff_right h1).mpr (e.symm ▸ h3)
  rcases le_total a v with h | h
  · exact aux _ hdiv (pow_dvd_pow _ h)
  · exact (hD.not_ge (aux _ ((pow_dvd_pow _ h).trans hdiv) (dvd_refl _))).elim

private theorem step_near {z v k B a : ℕ} (hD : B < 2 ^ v) (hdiv : 2 ^ a ∣ z)
    (h : near z v k B) :
    near (3 * z + 2 ^ a) v (3*k) (4*B) := by
  obtain ⟨d, hd, hdB, eq⟩ := h
  have ha := small_divisor hd (hdB.trans_lt hD) hdiv eq
  rw [near]
  rcases eq with e | e
  · exact ⟨3 * d + 2 ^ a, by omega, by omega, Or.inl (by rw [e]; ring)⟩
  · refine ⟨3 * d - 2 ^ a, by omega, by omega, Or.inr ?_⟩
    rw [mul_assoc]
    omega

theorem stay_near {Z A : ℕ → ℕ} (hdiv : ∀ t, 2 ^ A t ∣ Z t)
    (hstep : ∀ t, Z (t+1) = 3 * Z t + 2 ^ A t)
    {t v k B : ℕ} (h : near (Z t) v k B) (i : ℕ) (hi : 4 ^ i * B < 2 ^ v) :
    near (Z (t+i)) v (3 ^ i * k) (4 ^ i * B) := by
  induction i with
  | zero => simpa
  | succ i ih =>
    rw [pow_succ', mul_assoc] at hi
    have hp : 4 ^ i * B < 2 ^ v := by omega
    rw [← add_assoc, hstep, pow_succ', pow_succ', mul_assoc, mul_assoc]
    exact step_near hp (hdiv _) (ih hp)

private theorem high_quotient {z v k B : ℕ} (hk : k % 2 = 1) (hD : B < 2 ^ v)
    (h : near z v k B) : z / 2 ^ (v+1) = k / 2 := by
  obtain ⟨d, hd, hdB, eq⟩ := h
  have hk' : k = 2 * (k/2) + 1 := by omega
  have he : k * 2 ^ v = k / 2 * 2 ^ (v+1) + 2 ^ v := by
    calc
      _ = (2 * (k/2) + 1) * 2 ^ v := congrArg (· * 2 ^ v) hk'
      _ = _ := by rw [pow_succ]; ring
  have hr : (k / 2 + 1) * 2 ^ (v+1) = k * 2 ^ v + 2 ^ v := by
    rw [he, add_mul, one_mul]
    simp only [pow_succ]
    ring
  apply Nat.div_eq_of_lt_le
  · omega
  · omega

private theorem high_bits {z v k B : ℕ} (hk : k % 2 = 1) (hD : B < 2 ^ v)
    (h : near z v k B) (j : ℕ) :
    bitAt z (v+1+j) = bitAt k (1+j) := by
  unfold bitAt
  rw [divPow_add, high_quotient hk hD h, divPow_add, pow_one]

/-- A long constant block in an odd integer controls every bit above its
top, except possibly the bit at the top itself. -/
theorem orbit_transfer {X A : ℕ → ℕ} (hod : ∀ t, X t % 2 = 1)
    (hstep : ∀ t, 2 ^ A (t+1) * X (t+1) = 2 ^ A t * (3 * X t + 1))
    {t b v : ℕ} (hf : flatTop (X t) b v) :
    ∃ k, k % 2 = 1 ∧ ∀ i, 2*i+b < v → ∀ j,
      change (2 ^ A (t+i) * X (t+i)) (A t+v+1+j) ↔
      change (3 ^ i * k) (1+j) := by
  obtain ⟨k, hk, hnear⟩ := near_of_flat (hod t) hf
  have hs := scale_near (A t) hnear
  let Z : ℕ → ℕ := fun s => 2 ^ A s * X s
  have hdiv : ∀ s, 2 ^ A s ∣ Z s := fun _ => dvd_mul_right _ _
  have h : ∀ s, Z (s+1) = 3 * Z s + 2 ^ A s := by
    intro s
    unfold Z
    rw [hstep]
    ring
  refine ⟨k, hk, ?_⟩
  intro i hi j
  have hD : 4 ^ i * (2 ^ A t * 2 ^ b) < 2 ^ (A t+v) := by
    rw [show (4 : ℕ) = 2^2 by rfl, ← pow_mul, ← pow_add, ← pow_add]
    exact Nat.pow_lt_pow_right (by decide) (by omega)
  have hs' := stay_near hdiv h hs i hD
  have hk' : 3 ^ i * k % 2 = 1 := by
    exact Nat.odd_iff.mp (((show Odd (3 : ℕ) by decide).pow).mul (Nat.odd_iff.mpr hk))
  have he := high_bits hk' hD hs'
  unfold change
  change (bitAt (Z (t+i)) _ ≠ bitAt (Z (t+i)) _) ↔ _
  rw [he, ← show A t + v + 1 + (j + 1) = A t + v + 1 + j + 1 by omega,
      he, add_assoc 1 j 1]

#print axioms stay_near
#print axioms orbit_transfer
/-! The multiplier used in PATTERNS.md gives an arbitrary additive
constant D prime to 3. Its negative residue may change sign. -/

private theorem step_multiplier {z v k B a D : ℕ} (hD : B < 2 ^ v)
    (hdiv : 2 ^ a ∣ z) (hcop : ¬3 ∣ D) (h : near z v k B) :
    near (3 * z + D * 2 ^ a) v (3*k) ((3+D)*B) := by
  obtain ⟨d, hd, hdB, eq⟩ := h
  have ha := small_divisor hd (hdB.trans_lt hD) hdiv eq
  have hs := Nat.mul_le_mul_left D (ha.trans hdB)
  have hne : 3*d ≠ D * 2 ^ a := by
    intro he
    have hh : ∀ j : ℕ, ¬3 ∣ D * 2 ^ j := by
      intro j
      induction j with
      | zero => simpa
      | succ j ih => rw [pow_succ, ← mul_assoc]; omega
    apply hh a
    rw [← he]
    exact dvd_mul_right _ _
  rw [near, add_mul]
  rcases eq with e | e
  · exact ⟨3 * d + D * 2 ^ a, by omega, by omega, Or.inl (by rw [e]; ring)⟩
  · rw [mul_assoc]
    rcases lt_or_gt_of_ne hne with hl | hg
    · exact ⟨D * 2 ^ a - 3 * d, by omega, by omega, Or.inl (by omega)⟩
    · exact ⟨3 * d - D * 2 ^ a, by omega, by omega, Or.inr (by omega)⟩

theorem stay_multiplier {Z A : ℕ → ℕ} {D : ℕ} (hcop : ¬3 ∣ D)
    (hdiv : ∀ t, 2 ^ A t ∣ Z t)
    (hstep : ∀ t, Z (t+1) = 3 * Z t + D * 2 ^ A t)
    {t v k B : ℕ} (h : near (Z t) v k B)
    (i : ℕ) (hi : (3+D) ^ i * B < 2 ^ v) :
    near (Z (t+i)) v (3 ^ i * k) ((3+D) ^ i * B) := by
  induction i with
  | zero => simpa
  | succ i ih =>
    rw [pow_succ', mul_assoc] at hi
    have hp : (3+D)^i * B < 2 ^ v :=
      lt_of_le_of_lt (Nat.le_mul_of_pos_left _ (by omega : 0 < 3+D)) hi
    rw [← add_assoc, hstep, pow_succ', pow_succ', mul_assoc, mul_assoc]
    exact step_multiplier hp (hdiv _) hcop (ih hp)

/-- The changed-bit comparison for the fixed multiplier rows in PATTERNS. -/
theorem multiplier_transfer {Y A : ℕ → ℕ} {D : ℕ} (hcop : ¬3 ∣ D)
    (hod : ∀ t, Y t % 2 = 1)
    (hstep : ∀ t, 2 ^ A (t+1) * Y (t+1) = 2 ^ A t * (3 * Y t + D))
    {t b v : ℕ} (hf : flatTop (Y t) b v) :
    ∃ k, k % 2 = 1 ∧ ∀ i, (3+D)^i * 2^b < 2^v → ∀ j,
      change (2 ^ A (t+i) * Y (t+i)) (A t+v+1+j) ↔
      change (3 ^ i * k) (1+j) := by
  obtain ⟨k, hk, hnear⟩ := near_of_flat (hod t) hf
  have hs := scale_near (A t) hnear
  let Z : ℕ → ℕ := fun s => 2 ^ A s * Y s
  have hdiv : ∀ s, 2 ^ A s ∣ Z s := fun _ => dvd_mul_right _ _
  have h : ∀ s, Z (s+1) = 3 * Z s + D * 2 ^ A s := by
    intro s
    unfold Z
    rw [hstep]
    ring
  refine ⟨k, hk, ?_⟩
  intro i hi j
  have hD : (3+D)^i * (2 ^ A t * 2 ^ b) < 2 ^ (A t+v) := by
    rw [mul_left_comm, pow_add]
    exact Nat.mul_lt_mul_of_pos_left hi (pow_pos (by decide) _)
  have hs' := stay_multiplier hcop hdiv h hs i hD
  have hk' : 3 ^ i * k % 2 = 1 :=
    Nat.odd_iff.mp (((show Odd (3 : ℕ) by decide).pow).mul (Nat.odd_iff.mpr hk))
  have he := high_bits hk' hD hs'
  unfold change
  change (bitAt (Z (t+i)) _ ≠ bitAt (Z (t+i)) _) ↔ _
  rw [he, ← show A t + v + 1 + (j + 1) = A t + v + 1 + j + 1 by omega,
      he, add_assoc 1 j 1]

#print axioms stay_multiplier
#print axioms multiplier_transfer
end Runs
