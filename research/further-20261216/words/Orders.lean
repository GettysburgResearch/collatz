import Std

/-! Local orders in TORUS and DIAGONAL. These statements work at each
prime outside 6X, with unbounded multiplicities. The letters a,b,c are
the first three orders and n is the terminal order. -/
namespace FourOrders
set_option maxHeartbeats 2000000

def charge (a n : Nat) := a+n-1
def loss (a b c n : Nat) := if a+b+c+n = 1 then 1 else 0
def terminal (a b c n : Nat) := if a+b+c = 0 ∧ n = 1 then 1 else 0
def J (a b c n : Nat) :=
  (charge a n + charge b n + charge c n + terminal a b c n) - (n + (n-1))
def T (a b c n : Nat) :=
  if n=0 ∧ a ≤ 1 ∧ b ≤ 1 ∧ c ≤ 1 ∧ 2 ≤ a+b+c then 1 else 0
def pair (a b c n : Nat) := if a=1 ∧ b=1 ∧ c=0 ∧ n=0 then 1 else 0
def triple (a b c n : Nat) := if a=1 ∧ b=1 ∧ c=1 ∧ n=0 then 1 else 0
def extra (a b c n : Nat) :=
  if 0 < a ∧ n=0 ∧ T a b c n=0 then 1 else 0
def nz (a b : Nat) := if a=b then 0 else 1

theorem total (a b c n : Nat) :
    n+(n-1)+J a b c n =
      charge a n + charge b n + charge c n + terminal a b c n ∧
    terminal a b c n ≤ loss a b c n := by
  unfold J charge terminal loss
  split <;> split <;> omega

theorem labels (a b c n : Nat) :
    T a b c n = pair a b c n + pair b c a n + pair a c b n + triple a b c n ∧
    pair a b c n + triple a b c n ≤ min a b := by
  unfold T pair triple
  split <;> split <;> split <;> split <;> split <;> omega

theorem early (a b c n : Nat) :
    a+(n-1)+pair b c a n = charge a n + T a b c n + extra a b c n ∧
    extra a b c n ≤ J a b c n + loss a b c n := by
  unfold extra T pair J charge terminal loss
  repeat' first | omega | split

theorem upperR (a b c n : Nat) :
    nz (a+b+c) n ≤ T a b c n + (n-1) + J a b c n + loss a b c n := by
  unfold nz T J charge terminal loss
  repeat' first | omega | split

theorem upperQ (a b c n : Nat) :
    nz (a+b) (c+n) ≤ charge c n + pair a b c n + triple a b c n +
      J a b c n + loss a b c n := by
  unfold nz pair triple J charge terminal loss
  repeat' first | omega | split

theorem upperPair (a b c n : Nat) :
    max (nz (a+b+c) n) (nz a 0) ≤ charge a n + T a b c n + J a b c n + loss a b c n := by
  unfold nz T J charge terminal loss
  repeat' first | omega | split

#print axioms total
#print axioms labels
#print axioms early
#print axioms upperR
#print axioms upperQ
#print axioms upperPair
end FourOrders
