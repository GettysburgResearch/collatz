import Mathlib.RingTheory.Radical
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring

/-!
A single logarithmic estimate for an abc equation involving a large power of two.
No external arithmetic theorem is declared as an axiom.
-/
namespace PrefixPower
open UniqueFactorizationMonoid
noncomputable section

def ABCAt (K : ℝ) : Prop :=
  ∀ a b c : ℕ, 0 < a → 0 < b → a + b = c → Nat.Coprime a b →
    (c : ℝ) ≤ K * ((radical (a*b*c) : ℕ) : ℝ) ^ (1 + (1:ℝ)/10000)

def L (n : ℕ) : ℝ := Real.log n / Real.log 2

theorem logTwo : 0 < Real.log 2 := Real.log_pos (by norm_num)
theorem L_nonneg (n : ℕ) : 0 ≤ L n :=
  div_nonneg (Real.log_natCast_nonneg n) logTwo.le

theorem L_mono {m n : ℕ} (hm : 0 < m) (h : m ≤ n) : L m ≤ L n :=
  div_le_div_of_nonneg_right (Real.log_le_log (by exact_mod_cast hm)
    (by exact_mod_cast h)) logTwo.le

@[simp] theorem L_one : L 1 = 0 := by simp [L]
@[simp] theorem L_two : L 2 = 1 := by
  simp [L, div_self logTwo.ne']

theorem L_mul {m n : ℕ} (hm : 0 < m) (hn : 0 < n) : L (m*n) = L m + L n := by
  unfold L
  rw [Nat.cast_mul, Real.log_mul (by positivity) (by positivity), add_div]

theorem L_pow (m n : ℕ) : L (m^n) = n * L m := by
  unfold L
  rw [Nat.cast_pow, Real.log_pow, mul_div_assoc]

set_option exponentiation.threshold 512 in
theorem L_three : L 3 ≤ 1585/1000 := by
  have h := L_mono (m:=3^200) (n:=2^317) (by positivity) (by decide)
  rw [L_pow, L_pow, L_two] at h
  norm_num at h
  linarith

theorem rad_le {a : ℕ} (ha : 0 < a) : L (radical a) ≤ L a :=
  L_mono (Nat.radical_pos _) (Nat.radical_le_self_iff.mpr ha.ne')

theorem rad_mul (a b : ℕ) :
    L (radical (a*b)) ≤ L (radical a) + L (radical b) := by
  rw [← L_mul (Nat.radical_pos _) (Nat.radical_pos _)]
  exact L_mono (Nat.radical_pos _) (Nat.le_of_dvd
    (Nat.mul_pos (Nat.radical_pos _) (Nat.radical_pos _)) radical_mul_dvd)

theorem rad_power {a k : ℕ} (ha : 0 < a) (hk : 0 < k) :
    L (radical (a^k)) ≤ L a := by
  rw [radical_pow _ hk.ne']
  exact rad_le ha

theorem rad_divisor {a b : ℕ} (hab : a ∣ b) (hb : 0 < b) :
    L (radical a) ≤ L (radical b) :=
  L_mono (Nat.radical_pos _)
    (Nat.le_of_dvd (Nat.radical_pos _) (radical_dvd_radical hab hb.ne'))

theorem abc_log {K : ℝ} (hK : 0 < K) (abc : ABCAt K)
    {a b c : ℕ} (ha : 0 < a) (hb : 0 < b) (he : a+b=c) (hg : Nat.Coprime a b) :
    L c ≤ Real.log K / Real.log 2 + (1 + (1:ℝ)/10000) *
      (L (radical a) + L (radical b) + L (radical c)) := by
  have hc : 0 < c := by omega
  have hr := Nat.radical_pos (a*b*c)
  have h := Real.log_le_log (by exact_mod_cast hc) (abc a b c ha hb he hg)
  rw [Real.log_mul hK.ne' (by positivity), Real.log_rpow (by positivity)] at h
  have hh := div_le_div_of_nonneg_right h logTwo.le
  rw [add_div, mul_div_assoc] at hh
  change L c ≤ _ + _ * L (radical (a*b*c)) at hh
  linarith [rad_mul (a*b) c, rad_mul a b]

/-- Either side of a primitive equation can carry the large power of two. -/
theorem clock {K : ℝ} (hK : 0 < K) (abc : ABCAt K)
    {s B U V : ℕ} (hs : 0 < s) (hB : 0 < B) (hU : 0 < U) (hV : 0 < V)
    (hu : Odd U) (he : U + V = 2^s * B ∨ U + 2^s * B = V) :
    (s : ℝ) ≤ Real.log K / Real.log 2 +
      (1 + (1:ℝ)/10000) * (1 + L (radical U) + L (radical V)) + L B / 10000 := by
  let G := Nat.gcd U (2^s * B)
  have hg : 0 < G := Nat.gcd_pos_of_pos_left _ hU
  have hgu : G ∣ U := Nat.gcd_dvd_left _ _
  have hgB : G ∣ B := by
    have h2 : Nat.Coprime G 2 := Nat.Coprime.of_dvd_left hgu hu.coprime_two_right
    exact (h2.pow_right s).dvd_of_dvd_mul_left (Nat.gcd_dvd_right U (2^s * B))
  obtain ⟨u,hu'⟩ := hgu
  obtain ⟨b,hb'⟩ := hgB
  have hbw : 2^s * B = G * (2^s*b) := by rw [hb']; ring
  have huv : G ∣ V := by
    rcases he with e|e
    · exact (Nat.dvd_add_right (show G ∣ U from ⟨u,hu'⟩)).mp (e.symm ▸ ⟨_,hbw⟩)
    · rw [← e]
      exact dvd_add ⟨_,hu'⟩ ⟨_,hbw⟩
  obtain ⟨v,hv'⟩ := huv
  have hu0 : 0 < u := Nat.pos_of_ne_zero (by intro h; simp [h] at hu'; omega)
  have hb0 : 0 < b := Nat.pos_of_ne_zero (by intro h; simp [h] at hb'; omega)
  have hv0 : 0 < v := Nat.pos_of_ne_zero (by intro h; simp [h] at hv'; omega)
  have hwb : 0 < 2^s*b := by positivity
  have hcop : Nat.Coprime u (2^s*b) := by
    have h := Nat.coprime_div_gcd_div_gcd (m:=U) (n:=2^s*B) hg
    change Nat.Coprime (U / G) (2^s*B / G) at h
    rw [hu', hbw, Nat.mul_div_cancel_left _ hg, Nat.mul_div_cancel_left _ hg] at h
    exact h
  have hred : u+v = 2^s*b ∨ u+2^s*b = v := by
    rw [hu', hv', hbw, ← Nat.left_distrib, ← Nat.left_distrib] at he
    exact he.imp (Nat.eq_of_mul_eq_mul_left hg) (Nat.eq_of_mul_eq_mul_left hg)
  have hmain : L (2^s*b) ≤ Real.log K / Real.log 2 +
      (1 + (1:ℝ)/10000) * (L (radical u) + L (radical v) + L (radical (2^s*b))) := by
    rcases hred with h|h
    · rw [← h] at hcop
      exact abc_log hK abc hu0 hv0 h (by simpa using hcop)
    · have hlog := abc_log hK abc hu0 hwb h hcop
      linarith [L_mono hwb (show 2^s*b ≤ v by omega)]
  rw [L_mul (by positivity) hb0, L_pow, L_two] at hmain
  have hu1 := rad_divisor (show u ∣ U from ⟨G,hu'.trans (Nat.mul_comm G u)⟩) hU
  have hv1 := rad_divisor (show v ∣ V from ⟨G,hv'.trans (Nat.mul_comm G v)⟩) hV
  have hh := rad_power (show 0 < 2 by decide) hs
  rw [L_two] at hh
  have hb1 := L_mono hb0 (Nat.le_of_dvd hB (show b ∣ B from ⟨G,hb'.trans (Nat.mul_comm G b)⟩))
  linarith [rad_mul (2^s) b, rad_le hb0]

end
end PrefixPower
