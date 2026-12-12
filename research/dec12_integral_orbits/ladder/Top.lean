import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Two exact estimates for the normalized reverse operator. Here n is
raw duration, q is the number of odd ticks, and k counts either edges
or passages. We verify the estimates themselves, not the analytic
operator limits.
-/
namespace ThreeFifths.Top

/-- After clearing denominators, (3^q/2^n / (3/2)^k)^112 ≤ 2^(-(n-k)). -/
def Budget (n q k : ℕ) : Prop :=
  k ≤ n ∧ k ≤ q ∧ q ≤ n ∧
  3^(112*q) * 2^(n-k + 112*k) ≤ 3^(112*k) * 2^(112*n)

theorem join {n q k r s l : ℕ} (a : Budget n q k) (b : Budget r s l) :
    Budget (n+r) (q+s) (k+l) := by
  obtain ⟨hn,hq,hqn,ha⟩ := a
  obtain ⟨hr,hs,hsr,hb⟩ := b
  refine ⟨by omega,by omega,by omega,?_⟩
  have he : n+r-(k+l)+112*(k+l) = n-k+112*k+(r-l+112*l) := by omega
  rw [he,Nat.mul_add 112 q,Nat.mul_add 112 k,Nat.mul_add 112 n,
      pow_add,pow_add,pow_add,pow_add]
  convert Nat.mul_le_mul ha hb using 1 <;> ring

set_option exponentiation.threshold 1200 in
theorem pieces :
    Budget 0 0 0 ∧ Budget 1 1 1 ∧ Budget 3 2 1 ∧
    Budget 5 3 0 ∧ Budget 8 5 0 ∧ Budget 5 3 1 ∧ Budget 8 5 1 := by
  unfold Budget
  decide +kernel

theorem downhill (n q k : ℕ) (hk : k ≤ 1) (h : 3 < n)
    (hlo : 3*n ≤ 5*q) (hhi : 5*q ≤ 3*n+1) : Budget n q k := by
  obtain ⟨-, -, -, b5,b8,c5,c8⟩ := pieces
  induction n using Nat.strong_induction_on generalizing q with
  | ind n ih =>
    by_cases he : n ≤ 8
    · have e : (n=5 ∧ q=3) ∨ (n=8 ∧ q=5) := by
        rcases show n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=8 by omega with v|v|v|v|v <;> omega
      rcases e with ⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;>
        rcases show k=0 ∨ k=1 by omega with rfl|rfl <;> assumption
    · have v := ih (n-5) (by omega) (q-3) (by omega) (by omega) (by omega)
      have r := join v b5
      rwa [Nat.sub_add_cancel (by omega : 5 ≤ n),
           Nat.sub_add_cancel (by omega : 3 ≤ q), Nat.add_zero] at r

/-- z is d times the current state plus d. A reverse orbit avoiding
    -1 has nonzero z, including at both endpoints. -/
inductive Away (d : ℤ) : ℤ → ℤ → ℕ → ℕ → Prop
  | stop (z : ℤ) (hz : z ≠ 0) : Away d z z 0 0
  | odd {z t y : ℤ} {q e : ℕ} (hz : z ≠ 0) (ht : 3*t = 2*z)
      (tail : Away d t y q e) : Away d z y (q+1) e
  | even {z y : ℤ} {q e : ℕ} (hz : z ≠ 0)
      (tail : Away d (2*z-d) y q e) : Away d z y q (e+1)

theorem away {d z y : ℤ} {q e : ℕ} (r : Away d z y q e) :
    3^q ≤ 2^q * (2+d.natAbs)^e * z.natAbs := by
  induction r with
  | stop x hx => simp only [pow_zero, one_mul]; exact Int.natAbs_pos.mpr hx
  | @odd z t y q e _ ht _ ih =>
    have a := congrArg Int.natAbs ht
    rw [Int.natAbs_mul,Int.natAbs_mul] at a
    change 3 * t.natAbs = 2 * z.natAbs at a
    rw [pow_succ,pow_succ]
    calc
      _ ≤ 2^q * (2+d.natAbs)^e * t.natAbs * 3 := Nat.mul_le_mul_right 3 ih
      _ = 2^q * (2+d.natAbs)^e * (3*t.natAbs) := by ring
      _ = _ := by rw [a]; ring
  | @even z y q e hz _ ih =>
    have a : (2*z-d).natAbs ≤ (2+d.natAbs)*z.natAbs := by
      have b := Int.natAbs_sub_le (2*z) d
      rw [Int.natAbs_mul] at b
      change _ ≤ 2*z.natAbs+d.natAbs at b
      have p := Nat.mul_le_mul_left d.natAbs (show 1 ≤ z.natAbs from Int.natAbs_pos.mpr hz)
      rw [Nat.add_mul]
      omega
    exact le_trans ih (le_trans (Nat.mul_le_mul_left _ a) (by rw [pow_succ]; exact le_of_eq (by ring)))

#print axioms pieces
#print axioms join
#print axioms downhill
#print axioms away

end ThreeFifths.Top
