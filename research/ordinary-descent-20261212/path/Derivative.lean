import DMod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

namespace OrdinaryDescent.Diff

def ProductRule (D : ℕ → ℤ) : Prop :=
  ∀ x y : ℕ, D (x*y) = x * D y + y * D x

def Fan (D : ℕ → ℤ) (y : ℕ) : Prop :=
  ∀ k z : ℕ, 0 < k → 2^k * y = 3*z + 1 → D (2^k*y) = D (3*z)

theorem twice_pow (D : ℕ → ℤ) (rule : ProductRule D) (x n : ℕ) :
    (x:ℤ) * D (x^n) = (x:ℤ)^n * (n:ℤ) * D x := by
  induction n with
  | zero =>
    have h := rule 1 1
    simp at h
    simp [h]
  | succ n ih =>
    rw [pow_succ, rule, Int.natCast_pow, Int.natCast_succ, pow_succ]
    linear_combination (x:ℤ) * ih

theorem div_power (D : ℕ → ℤ) (rule : ProductRule D) (m a : ℕ) :
    (3:ℤ)^m ∣ D (3^(m+1)*a) := by
  have d := twice_pow D rule 3 (m+1)
  have e : D (3^(m+1)) = (3:ℤ)^m * ((m:ℤ)+1) * D 3 := by
    norm_num at d
    rw [pow_succ (3:ℤ)] at d
    apply Int.eq_of_mul_eq_mul_left (show (3:ℤ) ≠ 0 by decide)
    linear_combination d
  rw [rule, Int.natCast_pow, e]
  refine ⟨3 * D a + a * ((m:ℤ)+1) * D 3,?_⟩
  norm_num
  ring

theorem test (D : ℕ → ℤ) (rule : ProductRule D) (y : ℕ) (fan : Fan D y)
    (m k a : ℕ) (hk : 0 < k) (h : 2^k*y = 1 + 3^(m+1)*a) :
    (3:ℤ)^m ∣ (k:ℤ) * ((y:ℤ) * D 2) + 2 * D y := by
  have eq : 2^k*y = 3*(3^m*a)+1 := by rw [h]; ring
  have e := fan k _ hk eq
  rw [show 3*(3^m*a) = 3^(m+1)*a by ring] at e
  have dh : (3:ℤ)^m ∣ D (2^k*y) := by rw [e]; exact div_power D rule m a
  have base := twice_pow D rule 2 k
  have dh' := dvd_mul_of_dvd_left dh (2:ℤ)
  have id : D (2^k*y)*2 = (2:ℤ)^k * (k * ((y:ℤ) * D 2) + 2 * D y) := by
    rw [rule, Int.natCast_pow]
    norm_num at base ⊢
    linear_combination (y:ℤ) * base
  rw [id] at dh'
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_pow] at dh'
  rw [← Int.natAbs_dvd_natAbs,Int.natAbs_pow]
  exact ((Nat.Coprime.pow_left m ((show Nat.Coprime 3 2 by decide).pow_right k))).dvd_of_dvd_mul_left dh'

theorem pure (y : ℕ) (hu : y%3 ≠ 0) (odd : y%2 = 1) (hy : 1 < y)
    (A B : ℤ) (hA : 0 ≤ A)
    (h : ∀ m k a : ℕ, 0 < k → 2^k*y = 1 + 3^(m+1)*a →
          (3:ℤ)^m ∣ (k:ℤ)*A + B) : A = 0 := by
  let u := A.toNat
  let P := B.toNat
  let N := (-B).toNat
  have hu' : (u:ℤ) = A := by unfold u; omega
  have hB : B = (P:ℤ) - N := by unfold P N; omega
  let m := 4^P + 4^N * y^(2*u)
  obtain ⟨k,a,hk,e⟩ := hit y m hu
  have hm := h m k a hk e
  have mod1 : 2^k*y ≡ 1 [MOD 3^m] := by
    rw [e,pow_succ, mul_assoc]
    exact Nat.add_mul_mod_self_left 1 _ _
  have mod2 : k*u + P ≡ N [MOD 3^m] := by
    apply Nat.ModEq.symm
    rw [Nat.modEq_iff_dvd]
    push_cast
    rw [hu', hB] at *
    convert hm using 1
    ring
  have ep := elim_exp k y m u P N mod1 mod2
  have big : m < 3^m := Nat.lt_two_pow_self.trans_le (Nat.pow_le_pow_left (by decide : 2 ≤ 3) m)
  have final := ep.eq_of_lt_of_lt ((Nat.le_add_right _ _).trans_lt big)
    ((Nat.le_add_left _ _).trans_lt big)
  by_contra hn
  have ux : u ≠ 0 := by omega
  have dvd : y ∣ 4^P := by
    rw [final]
    apply dvd_mul_of_dvd_right
    simpa using (Nat.pow_dvd_pow y (show 1 ≤ 2*u by omega))
  have cp : Nat.Coprime y 2 := by
    change y.gcd 2 = 1
    rw [Nat.gcd_comm, Nat.gcd_rec, odd]
    decide
  have cp' := (cp.pow_right 2).pow_right P
  have he := cp'.eq_one_of_dvd dvd
  omega

theorem fan_two (D : ℕ → ℤ) (rule : ProductRule D) (y : ℕ)
    (hu : y % 3 ≠ 0) (odd : y % 2 = 1) (hy : 1 < y) (fan : Fan D y) :
    D 2 = 0 := by
  have h := test D rule y fan
  have yn : (y:ℤ) ≠ 0 := by omega
  by_cases nn : 0 ≤ (y:ℤ) * D 2
  · exact (mul_eq_zero.mp (pure y hu odd hy _ _ nn h)).resolve_left yn
  · have hn : 0 ≤ -((y:ℤ) * D 2) := by omega
    have neg : -((y:ℤ) * D 2) = 0 := by
      apply pure y hu odd hy _ (-(2 * D y)) hn
      intro m k a hk he
      rw [mul_neg, ← neg_add]
      obtain ⟨v, hv⟩ := h m k a hk he
      exact ⟨-v, by rw [hv, mul_neg]⟩
    exact (mul_eq_zero.mp (neg_eq_zero.mp neg)).resolve_left yn

theorem fan_unit (D : ℕ → ℤ) (rule : ProductRule D) (y : ℕ) (hu : y % 3 ≠ 0)
    (fan : Fan D y) (h2 : D 2 = 0) : D y = 0 := by
  let m := (2 * D y).natAbs
  obtain ⟨k,a,hk,e⟩ := hit y m hu
  have h := test D rule y fan m k a hk e
  rw [h2, mul_zero, mul_zero, zero_add] at h
  have big : m < 3^m := Nat.lt_two_pow_self.trans_le (Nat.pow_le_pow_left (by decide : 2 ≤ 3) m)
  have hz : 2 * D y = 0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs h (by
    rw [Int.natAbs_pow]; exact big)
  omega

/-- Any nonempty collection of whole positive shortcut components.
We need no assumptions about the membership of zero. -/
structure Basin (P : ℕ → Prop) : Prop where
  member : ∃ y, 0 < y ∧ P y
  even : ∀ x, 0 < x → (P (2*x) ↔ P x)
  odd : ∀ x, P (2*x+1) ↔ P (3*x+2)

def AddOn (P : ℕ → Prop) (D : ℕ → ℤ) : Prop :=
  ∀ z, z%2 = 1 → P z → D (3*z+1) = D (3*z)

variable {P : ℕ → Prop} {D : ℕ → ℤ}

theorem Basin.scale (S : Basin P) (y : ℕ) (hy : 0 < y) (k : ℕ) :
    P (2^k * y) ↔ P y := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, mul_comm (2^k), mul_assoc, S.even _ (Nat.mul_pos (by exact Nat.pow_pos (by decide)) hy)]
    exact ih

theorem Basin.pre (S : Basin P) {y z k : ℕ} (hy : 0 < y) (mem : P y)
    (hk : 0 < k) (h : 2^k*y = 3*z+1) : z%2=1 ∧ P z := by
  have py := (S.scale y hy k).mpr mem
  cases k with
  | zero => omega
  | succ k =>
    rw [pow_succ, mul_comm (2^k), mul_assoc] at h
    rw [pow_succ, mul_comm (2^k), mul_assoc] at py
    have e : z = 2*(z/2)+1 := by omega
    have t : 2^k*y = 3*(z/2) + 2 := by omega
    have b := (S.even _ (by omega : 0 < 2^k*y)).mp py
    rw [t, ← S.odd, ← e] at b
    exact ⟨by omega,b⟩

theorem Basin.fan (S : Basin P) (add : AddOn P D)
    (y : ℕ) (hy : 0 < y) (mem : P y) : Fan D y := by
  intro k z hk he
  have v := S.pre hy mem hk he
  rw [he]
  exact add z v.1 v.2

theorem Basin.has_unit (S : Basin P) :
    ∃ y, 0 < y ∧ P y ∧ y%3 ≠ 0 := by
  obtain ⟨y,hy,mem⟩ := S.member
  induction y using Nat.strong_induction_on with
  | ind y ih =>
    by_cases e : y%2 = 0
    · have b := (S.even (y/2) (by omega)).mp (by rwa [show 2*(y/2) = y by omega])
      exact ih (y/2) (by omega) (by omega) b
    · have b := (S.odd (y/2)).mp (by rwa [show 2*(y/2)+1 = y by omega])
      exact ⟨3*(y/2)+2, by omega,b,by omega⟩

theorem Basin.large_odd_unit (S : Basin P) :
    ∃ z, 1 < z ∧ z%2 = 1 ∧ z%3 ≠ 0 ∧ P z := by
  obtain ⟨y,hy,mem,hu⟩ := S.has_unit
  obtain ⟨k,a,hk,e⟩ := hit y 1 hu
  have f : 2^(k+4)*y = 3*(5+48*a)+1 := by
    rw [pow_add,mul_right_comm,e]; ring
  have g := S.pre hy mem (by omega) f
  exact ⟨5+48*a,by omega,g.1,by omega,g.2⟩

theorem rigidity (S : Basin P) (rule : ProductRule D) (add : AddOn P D) :
    D 2 = 0 ∧ D 3 = 0 ∧ ∀ x, 0 < x → P x → D x = 0 := by
  obtain ⟨z,hz,odd,hu,mem⟩ := S.large_odd_unit
  have h2 := fan_two D rule z hu odd hz (S.fan add z (by omega) mem)
  have good (x : ℕ) (p : 0 < x) (px : P x) (q : x%3 ≠ 0) : D x = 0 :=
    fan_unit D rule x q (S.fan add x p px) h2
  have hz' := good z (by omega) mem hu
  have aux (x : ℕ) (ho : x%2=1) (px : P x) : (3:ℤ) * D x + (x:ℤ) * D 3 = 0 := by
    have b := (S.odd (x/2)).mp (by rwa [show 2*(x/2)+1 = x by omega])
    have e := add x ho px
    rw [show 3*x+1 = 2*(3*(x/2)+2) by omega, rule, rule, h2, good _ (by omega) b (by omega)] at e
    simpa using e.symm
  have h3 := aux z odd mem
  rw [hz',mul_zero,zero_add] at h3
  have three := (mul_eq_zero.mp h3).resolve_left (by omega)
  refine ⟨h2,three,?_⟩
  intro x hx px
  induction x using Nat.strong_induction_on with
  | ind x ih =>
    by_cases e : x%2 = 0
    · have eq : 2*(x/2) = x := by omega
      have b := (S.even (x/2) (by omega)).mp (by rwa [eq])
      have v := rule 2 (x/2)
      rw [eq,h2,ih _ (by omega) (by omega) b] at v
      simpa using v
    · have v := aux x (by omega) px
      rw [three, mul_zero] at v
      omega

#print axioms test
#print axioms pure
#print axioms fan_two
#print axioms fan_unit
#print axioms rigidity
end OrdinaryDescent.Diff
