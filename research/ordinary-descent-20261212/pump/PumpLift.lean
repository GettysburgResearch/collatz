import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! Ternary coverage of binary pumping sequences. All arguments use ordinary
integers, including the one-trit lift, with no topological closure step. -/
namespace OrdinaryDescent.Pump

def Unit (x : ℕ) := x % 3 ≠ 0

theorem unit_mul {a b : ℕ} (ha : Unit a) (hb : Unit b) : Unit (a*b) := by
  unfold Unit at *
  rw [Nat.mul_mod]
  rcases show a%3=1 ∨ a%3=2 by omega with h|h <;>
    rcases show b%3=1 ∨ b%3=2 by omega with g|g <;> rw [h,g] <;> decide

theorem two_unit (n : ℕ) : Unit (2^n) := by
  induction n with
  | zero => exact show (2:ℕ)^0%3≠0 by decide
  | succ n ih => rw [pow_succ]; exact unit_mul ih (by unfold Unit; decide)

theorem split_three (d : ℕ) (hd : 0 < d) :
    ∃ j u : ℕ, d = 3^j*u ∧ Unit u := by
  by_cases h : d%3 = 0
  · obtain ⟨j,u,hj,hu⟩ := split_three (d/3) (by omega)
    exact ⟨j+1,u,by rw [pow_succ',mul_assoc,← hj]; omega,hu⟩
  · exact ⟨0,d,by simp,h⟩
termination_by d
decreasing_by omega

/-- Every difference over a gap of three times the old period gains
exactly one factor of three. -/
theorem leap (f : ℕ → ℕ) (r u j : ℕ)
    (hr : r%3=1) (hu : Unit u)
    (step : ∀ n, f (n+1) = f n + 3^j*(u*r^n)) (k : ℕ) :
    ∃ v : ℕ, Unit v ∧ ∀ n, f (n+3^k) = f n + 3^(j+k)*(v*r^n) := by
  induction k with
  | zero => exact ⟨u,hu,step⟩
  | succ k ih =>
    obtain ⟨v,hv,h⟩ := ih
    have hrk : r^(3^k)%3=1 := by
      have a : r ≡ 1 [MOD 3] := hr
      change r^(3^k) ≡ 1 [MOD 3]
      simpa only [one_pow] using (a.pow (3^k))
    obtain ⟨a,ha⟩ : ∃ a, r^(3^k)=1+3*a := ⟨r^(3^k)/3,by omega⟩
    refine ⟨v*(1+3*(a+a^2)),unit_mul hv ?_,?_⟩
    · unfold Unit
      omega
    intro n
    rw [show n + 3^(k+1) = n+3^k+3^k+3^k by rw [pow_succ]; omega,
      h, h, h, show j+(k+1) = j+k+1 by omega,
      pow_succ 3 (j+k)]
    simp only [pow_add r,ha]
    ring

theorem trit (g : ℕ → ℕ) (k n : ℕ)
    (fixed : ∀ t, ∃ b, Unit b ∧ g (t+n) = g t+3^k*b ∧
      g (t+n+n) ≡ g t+3^k*(2*b) [MOD 3^(k+1)])
    (h : 3^k ∣ g 0) : ∃ t, 3^(k+1) ∣ g t := by
  obtain ⟨a,e⟩ := h
  obtain ⟨b,hb,h1,h2⟩ := fixed 0
  unfold Unit at hb
  have hc : ∀ z, z%3=0 → 3^(k+1) ∣ 3^k*z := fun z hz =>
    ⟨z/3,by rw [pow_succ,mul_assoc,show 3*(z/3)=z by omega]⟩
  by_cases g0 : a%3=0
  · exact ⟨0,e.symm ▸ hc a g0⟩
  by_cases g1 : (a+b)%3=0
  · exact ⟨0+n,by rw [h1,e,← Nat.mul_add]; exact hc _ g1⟩
  refine ⟨0+n+n, ?_⟩
  apply (Nat.modEq_zero_iff_dvd).mp
  apply h2.trans
  rw [e,← Nat.mul_add]
  exact Nat.modEq_zero_iff_dvd.mpr (hc _ (by
    rw [Nat.add_mod] at g1
    rw [Nat.add_mod, Nat.mul_mod]
    rcases show a%3=1 ∨ a%3=2 by omega with h|h <;>
      rcases show b%3=1 ∨ b%3=2 by omega with k|k <;> simp [h,k] at *))

theorem advance (g : ℕ → ℕ) (r j u : ℕ) (hu : Unit u) (hr : r % 3 = 1)
    (step : ∀ n, g (n+1) = g n + 3^j*(u*r^n))
    (h : 3^j ∣ g 0) (k : ℕ) : ∃ t, 3^(j+k) ∣ g t := by
  induction k with
  | zero => exact ⟨0,h⟩
  | succ k ih =>
    obtain ⟨a,ha⟩ := ih
    obtain ⟨v,hv,he⟩ := leap g r u j hr hu step k
    have d : ∃ t, 3^(j+k+1) ∣ g (a+t) := by
      apply trit (fun t => g (a+t)) (j+k) (3^k) _ (by simpa using ha)
      intro t
      have pow1 (k : ℕ) : r^k ≡ 1 [MOD 3] := by
        have b : r ≡ 1 [MOD 3] := hr
        simpa using b.pow k
      refine ⟨v*r^(a+t),unit_mul hv (show r^(a+t)%3≠0 by
        have : r^(a+t)%3=1 := pow1 _
        omega),by rw [← add_assoc,he],?_⟩
      simp only [← add_assoc]
      rw [he,he,pow_add r (a+t) (3^k)]
      have f := ((pow1 (3^k)).mul_left (v*r^(a+t))).mul_left' (3^(j+k))
      rw [mul_one,← pow_succ] at f
      convert (f.add_left (g (a+t)+3^(j+k)*(v*r^(a+t)))) using 1 <;> ring
    obtain ⟨t,ht⟩ := d
    exact ⟨a+t,ht⟩

#print axioms advance

end OrdinaryDescent.Pump
