import Std

namespace PaddedLanding

/-- The genuine shortcut endpoint and number of odd departures on a raw prefix. -/
def run : Nat → Nat → Nat × Nat
  | 0, x => (x, 0)
  | t+1, x =>
    let bit := x % 2
    let y := if bit = 0 then x / 2 else (3*x+1) / 2
    let later := run t y
    (later.1, later.2 + bit)

theorem evenHead (t x : Nat) : run (t+1) (2*x) = run t x := by
  have h : (2*x)%2 = 0 := by omega
  have k : 2*x/2 = x := by omega
  simp [run, h, k]

theorem dyadicPadding (j t x : Nat) : run (j+t) (2^j*x) = run t x := by
  induction j with
  | zero => simp
  | succ j ih =>
    have ha : j+1+t = j+t+1 := by omega
    have hm : 2^(j+1)*x = 2*(2^j*x) := by rw [Nat.pow_succ]; ac_rfl
    rw [ha, hm, evenHead, ih]

theorem distributedPadding (p q j k h l : Nat) :
    (2^j*3^h*p)*(2^k*3^l*q) = 2^(j+k)*3^(h+l)*(p*q) := by
  rw [Nat.pow_add, Nat.pow_add]
  ac_rfl

/-- A doubled centered count changes by minus one on each consecutive even. -/
theorem evenRunCap (before after h bound : Int) (hchange : after = before-h)
    (hbefore : before ≤ bound) (hafter : -bound ≤ after) : h ≤ 2*bound := by omega

#print axioms evenHead
#print axioms dyadicPadding
#print axioms distributedPadding
#print axioms evenRunCap
end PaddedLanding
