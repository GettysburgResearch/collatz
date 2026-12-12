import Std

/-!
Finite identities for the two orientations of the parity profile.
D is an odd integer clearing powers of three in a lift. The real
coordinate is represented by R/L in these scaled units, the lattice
is Z + g ℤ, and s chooses either orientation. No probabilistic
or asymptotic assertions are made in this file.
-/
namespace Symbolic63.Profile

def hit (s w g L R Z Y : Int) : Prop :=
  (∃ k, Y = Z + g*k) ∧
  0 ≤ s*(R-L*Y) ∧ w*(s*(R-L*Y)) < g*L

def edge (D a Y V : Int) : Prop := 2*V = (2*a+1)*Y + a*D

theorem unique {s w g L R Z Y V : Int} (hs : s=1 ∨ s = -1)
    (hw : 1 ≤ w) (hL : 0 < L)
    (h : hit s w g L R Z Y) (p : hit s w g L R Z V) : Y = V := by
  obtain ⟨⟨i,rfl⟩,h₁,h₂⟩ := h
  obtain ⟨⟨j,rfl⟩,p₁,p₂⟩ := p
  have hl := Int.mul_le_mul_of_nonneg_right hw h₁
  have pl := Int.mul_le_mul_of_nonneg_right hw p₁
  by_cases b : Z+g*i = Z+g*j
  · exact b
  rcases Int.lt_or_gt_of_ne b with lt|gt
  · have d : g ∣ (Z+g*j)-(Z+g*i) := ⟨j-i,by grind⟩
    have a := Int.mul_le_mul_of_nonneg_right (Int.le_of_dvd (by omega) d) (show 0 ≤ L by omega)
    rcases hs with rfl|rfl <;> grind
  · have d : g ∣ (Z+g*i)-(Z+g*j) := ⟨i-j,by grind⟩
    have a := Int.mul_le_mul_of_nonneg_right (Int.le_of_dvd (by omega) d) (show 0 ≤ L by omega)
    rcases hs with rfl|rfl <;> grind

theorem parity {D a Y V : Int} (hD : D%2=1) (ha : a=0 ∨ a=1)
    (e : edge D a Y V) : Y%2=a := by
  unfold edge at e
  rcases ha with rfl|rfl <;> omega

/-- Exact shrinkage by two of the gap divided by lattice spacing. -/
theorem distance {D a Y V : Int} (s L R : Int) (e : edge D a Y V) :
    s*((2*a+1)*R+a*D*L-(2*L)*V) = (2*a+1)*(s*(R-L*Y)) := by
  unfold edge at e
  have := congrArg (fun n => s*L*n) e
  grind

/-- One branch of the inverse and forward lift correspondence.
    In the probabilistic identity the new w is twice the old one. -/
theorem transport {D a s w g L R Z V W : Int}
    (hD : D%2=1) (ha : a=0 ∨ a=1)
    (odd : g%2=1) (hz : ∃ t, 2*W = (2*a+1)*Z+a*D + ((2*a+1)*g)*t) :
    hit s (2*w) ((2*a+1)*g) (2*L) ((2*a+1)*R+a*D*L) W V ↔
       ∃ Y, hit s w g L R Z Y ∧ Y%2=a ∧ edge D a Y V := by
  obtain ⟨t,ht⟩ := hz
  constructor
  · rintro ⟨⟨k,hk⟩,h₁,h₂⟩
    let Y := Z+g*(t+2*k)
    have e : edge D a Y V := by unfold edge Y; grind
    refine ⟨Y,⟨⟨t+2*k,rfl⟩,?_⟩,parity hD ha e,e⟩
    rw [distance s L R e] at h₁ h₂
    rcases ha with rfl|rfl <;> grind
  · rintro ⟨Y,⟨⟨k,hk⟩,h₁,h₂⟩,_,e⟩
    refine ⟨⟨(k-t)/2,?_⟩,?_⟩
    · have z : 2*(V-W) = (2*a+1)*g*(k-t) := by unfold edge at e; grind
      have even : (k-t)%2=0 := by
        have oo : ((2*a+1)*g)%2=1 := by
          rw [Int.mul_emod,odd]
          omega
        have zz : (2*(V-W))%2=0 := by omega
        rw [z,Int.mul_emod,oo] at zz
        omega
      have kt : k-t=2*((k-t)/2) := by omega
      have eq := congrArg (fun n => (2*a+1)*g*n) kt
      grind
    · rw [distance s L R e]
      rcases ha with rfl|rfl <;> grind

end Symbolic63.Profile

namespace Symbolic63.Profile

/-- Before the denominator is gone, a one bit lowers its
    exponent by one. The additive term uses the lower exponent. -/
theorem denominator (m : Int) (r : Nat) (h : m%2=1) :
    edge ((3:Int)^(r+1)) 1 m
        (3*((m+3^r)/2)) ∧ (m+3^r)%2=0 := by
  have odd : (3:Int)^r%2=1 := by
    induction r with
    | zero => rfl
    | succ r ih =>
      rw [Int.pow_succ,Int.mul_emod,ih]
      rfl
  unfold edge
  rw [Int.pow_succ]
  omega

/-- Distinct finite words of equal length and equal odd count
    have distinct affine numerators. -/
def q : List Bool → Nat
  | [] => 0
  | b::w => q w + b.toNat

def offset : List Bool → Nat
  | [] => 0
  | b::w => 3^(q w)*b.toNat + 2*offset w

theorem offset_unique {w v : List Bool} (hl : w.length=v.length)
    (hq : q w=q v) (he : offset w=offset v) : w=v := by
  induction w generalizing v with
  | nil => cases v <;> simp_all
  | cons b w ih =>
    cases v with
    | nil => simp at hl
    | cons c v =>
      have odd (i : Nat) : 3^i%2=1 := by
        induction i with
        | zero => rfl
        | succ i it =>
          rw [Nat.pow_succ,Nat.mul_mod,it]
      simp only [List.length_cons] at hl
      rw [offset,offset] at he
      rw [q,q] at hq
      have eq : b=c := by
        have := odd (q w)
        have := odd (q v)
        cases b <;> cases c <;> simp [Bool.toNat] at he ⊢ <;> omega
      subst c
      have ht : q w=q v := by omega
      rw [ht] at he
      rw [ih (by omega : w.length=v.length) ht (by omega)]

/-- A signed integer step always moves a positive magnitude on
    the negative half-axis to another positive magnitude. -/
def mag (x : Nat) : Nat := if x%2=0 then x/2 else (3*x-1)/2

def state (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => mag (state x n)

def count (x : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => count x n + state x n%2

theorem neg_step (x : Nat) (p : 0 < x) :
    0 < mag x ∧ 2*mag x ≤ 3^(x%2)*x := by
  unfold mag
  split
  next e => rw [e]; simp; omega
  next e =>
    rw [show x%2=1 by omega]
    simp
    omega

theorem negative (x n : Nat) (p : 0 < x) :
    0 < state x n ∧ 2^n * state x n ≤ 3^(count x n)*x := by
  induction n with
  | zero => simpa [state,count]
  | succ n ih =>
    obtain ⟨h,g⟩ := neg_step _ ih.1
    refine ⟨h,?_⟩
    rw [state,count,Nat.pow_succ,Nat.pow_add]
    calc
      _ = 2^n*(2*mag (state x n)) := by ac_rfl
      _ ≤ _ := Nat.mul_le_mul_left _ g
      _ = 3^(state x n%2)*(2^n*state x n) := by ac_rfl
      _ ≤ _ := Nat.mul_le_mul_left _ ih.2
      _ = _ := by ac_rfl

theorem lower_count (x n : Nat) (p : 0 < x) :
    2^n ≤ 3^(count x n)*x := by
  obtain ⟨h,g⟩ := negative x n p
  exact Nat.le_trans (Nat.le_mul_of_pos_right _ h) g

end Symbolic63.Profile

#print axioms Symbolic63.Profile.unique
#print axioms Symbolic63.Profile.parity
#print axioms Symbolic63.Profile.distance
#print axioms Symbolic63.Profile.transport
#print axioms Symbolic63.Profile.denominator
#print axioms Symbolic63.Profile.offset_unique
#print axioms Symbolic63.Profile.negative
#print axioms Symbolic63.Profile.lower_count
