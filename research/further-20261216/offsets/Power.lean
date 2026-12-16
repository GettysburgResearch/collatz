import Orbit

/-! An abc bound for every offset, and exclusion of paired higher powers. -/
namespace PrefixPower
open UniqueFactorizationMonoid

def Late (K : ℝ) (X s : ℕ) : Prop :=
  10000 ≤ s ∧ Real.log K / Real.log 2 + 1 + L 3 + L X ≤ s / 10000

theorem c_upper {a x : ℕ → ℕ} (p : Path a x) {j : ℕ} (hj : 0 < j) :
    L (C a j) ≤ (1585 / 1000) * A a j := by
  have hp : 0 < C a j := by obtain ⟨k, hk⟩ := p.oddC hj; omega
  have h := L_mono hp (show C a j ≤ 3 ^ A a j by exact (Nat.le_add_right _ _).trans (p.size j))
  rw [L_pow] at h
  exact h.trans ((mul_le_mul_of_nonneg_left L_three (Nat.cast_nonneg _)).trans_eq (mul_comm _ _))

theorem rad_lower {K : ℝ} (hK : 1 ≤ K) (abc : ABCAt K)
    {a x : ℕ → ℕ} (p : Path a x) {j : ℕ} (late : Late K (x 0) (A a j)) :
    9995 / 10000 * (A a j : ℝ) ≤ L (radical (C a j)) := by
  have hs : 0 < A a j := lt_of_lt_of_le (by decide) late.1
  have hj : 0 < j := Nat.pos_of_ne_zero (by rintro rfl; simp [A] at hs)
  have ho := p.oddC hj
  have hC : 0 < C a j := by obtain ⟨k, hk⟩ := ho; omega
  have hX := p.pos 0
  have h3 : 0 < 3 := by decide
  have he := clock (show 0 < K by linarith) abc hs (p.pos j) hC (Nat.mul_pos (pow_pos h3 j) hX) ho
    (Or.inl ((add_comm _ _).trans (p.identity j).symm))
  have hr := L_mono (p.pos j) (p.rise j)
  rw [L_mul (by positivity) hX, L_pow, L_two] at hr
  have hlogK := div_nonneg (Real.log_nonneg hK) logTwo.le
  linarith only [he, hr, late.2, rad_mul (3^j) (x 0), rad_power h3 hj, rad_le hX,
    rad_le hC, c_upper p hj, L_nonneg (x 0), L_nonneg 3, hlogK, Nat.cast_nonneg (α:=ℝ) (A a j)]

theorem class_size {a x : ℕ → ℕ} (p : Path a x) {j D u k : ℕ}
    (hj : 0 < j) (hD : 0 < D) (hu : 0 < u) (hk : 0 < k)
    (rep : C a j = D * u^k) :
    L D ≤ (1585 / 1000) * A a j ∧
    L D + k * L u ≤ (1585 / 1000) * A a j ∧
    L (radical (C a j)) ≤ L D + L u := by
  have h := c_upper p hj
  rw [rep, L_mul hD (pow_pos hu k), L_pow] at h
  refine ⟨le_trans (le_add_of_nonneg_right (mul_nonneg (Nat.cast_nonneg _) (L_nonneg _))) h, h, ?_⟩
  rw [rep]
  linarith only [rad_mul D (u^k), rad_le hD, rad_power hu hk]

theorem higher {K : ℝ} (hK : 1 ≤ K) (abc : ABCAt K)
    {a x : ℕ → ℕ} (p : Path a x) {j l D u v k : ℕ}
    (hj : Late K (x 0) (A a j)) (hl : Late K (x 0) (A a l)) (hjl : j < l)
    (hD : 0 < D) (hu : 0 < u) (hv : 0 < v) (hk : 3 ≤ k)
    (ej : C a j = D * u^k) (el : C a l = D * v^k) : False := by
  have K0 : 0 < K := by linarith
  have sj : 0 < A a j := lt_of_lt_of_le (by decide) hj.1
  have j0 : 0 < j := Nat.pos_of_ne_zero (by rintro rfl; simp [A] at sj)
  have l0 := lt_trans j0 hjl
  have k0 : 0 < k := by omega
  have ⟨d1,u1,_⟩ := class_size p j0 hD hu k0 ej
  have ⟨_,v1,v2⟩ := class_size p l0 hD hv k0 el
  have k3 : (3:ℝ) ≤ k := by exact_mod_cast hk
  have kc := mul_le_mul_of_nonneg_right k3 (L_nonneg u)
  have kd := mul_le_mul_of_nonneg_right k3 (L_nonneg v)
  have d2 : 706/1000*(A a l : ℝ) ≤ L D := by
    linarith only [v1,v2,kd,rad_lower hK abc p hl, Nat.cast_nonneg (α:=ℝ) (A a l)]
  obtain ⟨B,hB,h⟩ := Path.between (a:=a) hjl
  rw [el,ej] at h
  have oddD : Odd D := by
    have hd := p.oddC j0
    rw [ej] at hd
    exact (Nat.odd_mul.mp hd).1
  have hdiv : D ∣ B := by
    have hd : D ∣ 2^A a j * B := (Nat.dvd_add_right
      (show D ∣ 3^(l-j)*(D*u^k) from dvd_mul_of_dvd_right (dvd_mul_right _ _) _)).mp
        (h ▸ dvd_mul_right D (v^k))
    exact (oddD.coprime_two_right.pow_right _).dvd_of_dvd_mul_left hd
  obtain ⟨b,eb⟩ := hdiv
  have hb : 0 < b := Nat.pos_of_ne_zero (by rintro rfl; simp at eb; omega)
  have hrec : 3^(l-j) * u^k + 2^A a j * b = v^k := by
    apply Nat.eq_of_mul_eq_mul_left hD
    rw [h,eb]; ring
  have hodd : Odd (3^(l-j)*u^k) := by
    have ho := p.oddC j0
    rw [ej] at ho
    exact ((show Odd 3 from ⟨1,rfl⟩).pow).mul (Nat.odd_mul.mp ho).2
  have hp := clock K0 abc sj hb
    (Nat.mul_pos (pow_pos (show 0 < 3 by decide) (l-j)) (pow_pos hu k)) (pow_pos hv k)
    hodd (Or.inr hrec)
  have h3 := rad_power (show 0 < 3 by decide) (show 0 < l-j by omega)
  have hcost : L b ≤ k * L v := by
    rw [← L_pow]
    exact L_mono hb ((Nat.le_mul_of_pos_left _ (by positivity : 0 < 2 ^ A a j)).trans
      (by omega))
  have ht : (0:ℝ) < A a l := by exact_mod_cast (show 0 < A a l by have := hl.1; omega)
  have hlogK := div_nonneg (Real.log_nonneg hK) logTwo.le
  have hst : (A a j : ℝ) ≤ A a l := by exact_mod_cast Path.clock_mono (a:=a) hjl.le
  linarith only [hp, hcost, hlogK, hl.2, h3, rad_mul (3^(l-j)) (u^k),
    rad_power hu k0, rad_power hv k0, L_nonneg (x 0), L_nonneg 3,
    d1,d2,u1,v1,kc,kd,ht,hst]

end PrefixPower
