import Std

/-!
A constant-width binary gate for the word 11. The inputs to the main
lemma are a physical affine relation, a supply of odd suffixes, and
the corresponding sparse-gap estimates.
-/

namespace Pointwise63Sparse

theorem peel {q y : Nat} (h : ¬ 3^q ∣ 9*y) :
    ∃ k m, k+2 ≤ q ∧ y = 3^k*m ∧ ¬3 ∣ m := by
  induction q generalizing y with
  | zero => exact False.elim (h (by simp))
  | succ q ih =>
    by_cases hy : 3 ∣ y
    · obtain ⟨u,rfl⟩ := hy
      have h' : ¬3^q ∣ 9*u := by
        rintro ⟨v,hv⟩
        apply h
        refine ⟨v,?_⟩
        rw [Nat.mul_left_comm 9 3,hv,Nat.pow_succ]
        ac_rfl
      obtain ⟨k,m,hk,hu,hm⟩ := ih h'
      refine ⟨k+1,m,by omega,?_,hm⟩
      rw [hu,Nat.pow_succ]
      ac_rfl
    · have hp : 1 ≤ q := by
        by_cases hn : 1 ≤ q
        · exact hn
        have : q=0 := by omega
        subst q
        exact False.elim (h ⟨3*y,by omega⟩)
      exact ⟨0,y,by omega,by simp,hy⟩

theorem exact_of_divides {U V X Y L r u C : Nat}
    (eq : U*(L*Y+u) = V*(L*X+r)+C)
    (hr : 9*(V*r+C) < V*L) (hu : 9*(U*u) < V*L) (dv : V ∣ 9*Y) :
    U*u = V*r+C := by
  obtain ⟨m,hm⟩ := dv
  have eq' : V*L*(U*m)+9*(U*u) = V*L*(9*X)+9*(V*r+C) := by
    calc
      _ = 9*(U*(L*Y+u)) := by
        rw [Nat.mul_add U, Nat.mul_add 9]
        have : V*L*(U*m) = 9*(U*(L*Y)) := by
          rw [show V*L*(U*m) = L*(U*(V*m)) by ac_rfl, ← hm]
          ac_rfl
        rw [this]
      _ = 9*(V*(L*X+r)+C) := by rw [eq]
      _ = _ := by
        rw [Nat.mul_add V, Nat.add_assoc, Nat.mul_add]
        ac_rfl
  have h := congrArg (· % (V*L)) eq'
  rw [Nat.mul_add_mod, Nat.mul_add_mod, Nat.mod_eq_of_lt hu, Nat.mod_eq_of_lt hr] at h
  omega

theorem nine (m : Nat) (h : ¬3 ∣ m) :
    ∃ i c, i ≤ 5 ∧ 2^i*m = 9*c+8 := by
  rw [Nat.dvd_iff_mod_eq_zero] at h
  have res : m%9=1 ∨ m%9=2 ∨ m%9=4 ∨ m%9=5 ∨ m%9=7 ∨ m%9=8 := by omega
  have pick : ∃ i ≤ 5, 2^i*m%9=8 := by
    rcases res with r|r|r|r|r|r
    · exact ⟨3,by decide,by change 8*m%9=8; omega⟩
    · exact ⟨2,by decide,by change 4*m%9=8; omega⟩
    · exact ⟨1,by decide,by change 2*m%9=8; omega⟩
    · exact ⟨4,by decide,by change 16*m%9=8; omega⟩
    · exact ⟨5,by decide,by change 32*m%9=8; omega⟩
    · exact ⟨0,by decide,by change 1*m%9=8; omega⟩
  obtain ⟨i,hi,hc⟩ := pick
  exact ⟨i,2^i*m/9,hi,by omega⟩

theorem physical_bits {x i c b : Nat} (hi : i+2 ≤ b)
    (low : (9*c+7)*2^b < 9*(2^i*x)) (high : 9*(2^i*x) < (9*c+9)*2^b) :
    x/2^(b-i-2)%4=3 := by
  let k := b-i-2
  have L : 2^b = 2^i*(4*2^k) := by
    rw [show b=i+(2+k) by unfold k; omega,Nat.pow_add,Nat.pow_add]
  have e₁ : (9*c+7)*(4*2^k) < 9*x := by
    apply Nat.lt_of_mul_lt_mul_left (a:=2^i)
    rw [Nat.mul_left_comm (2^i) (9*c+7), ← L, Nat.mul_left_comm (2^i) 9]
    exact low
  have e₂ : 9*x < (9*c+9)*(4*2^k) := by
    apply Nat.lt_of_mul_lt_mul_left (a:=2^i)
    rw [Nat.mul_left_comm (2^i) (9*c+9), ← L, Nat.mul_left_comm (2^i) 9]
    exact high
  rw [Nat.add_mul, Nat.mul_assoc 9 c,
      Nat.mul_left_comm c 4] at e₁ e₂
  have f : x/2^k = 4*c+3 := by
    apply Nat.div_eq_of_lt_le
    · rw [Nat.add_mul,Nat.mul_assoc]
      omega
    · rw [show 4*c+3+1=4*c+4 by omega,Nat.add_mul,Nat.mul_assoc]
      omega
  change x/2^k%4=3
  rw [f]
  omega


theorem suffix_hit {x p m b u C s : Nat}
    (h : 2^s*(2^b*(p*m)+u) = (9*p)*x+C)
    (hm : ¬3 ∣ m) (hb : 7 ≤ b)
    (hu : 32*(2^s*u) < p*2^b) (hc : 32*C < p*2^b) :
    ∃ i ≤ 5, x/2^(b-i-2)%4=3 := by
  have ht : ¬3 ∣ 2^s*m := by
    intro h'
    exact hm (((show Nat.Coprime 3 2 by decide).pow_right s).dvd_of_dvd_mul_left h')
  obtain ⟨i,c,hi,e⟩ := nine _ ht
  have i32 : 2^i ≤ 32 := Nat.pow_le_pow_right (by decide) hi
  have h₁ : 2^i*C < p*2^b := Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ i32) hc
  have h₂ : 2^i*(2^s*u) < p*2^b :=
    Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ i32) hu
  have h₃ : (9*c+8)*(p*2^b)+2^i*(2^s*u) =
      p*(9*(2^i*x))+2^i*C := by
    rw [Nat.mul_add] at h
    calc
      _ = 2^i*(2^s*(2^b*(p*m))+2^s*u) := by
        rw [← e,Nat.mul_add (2^i)]
        ac_rfl
      _ = _ := by rw [h,Nat.mul_add]; ac_rfl
  refine ⟨i,hi,physical_bits (c:=c) (by omega) ?_ ?_⟩
  · apply Nat.lt_of_mul_lt_mul_left (a:=p)
    rw [Nat.mul_left_comm p (9*c+7),Nat.add_mul]
    rw [Nat.add_mul] at h₃
    omega
  · apply Nat.lt_of_mul_lt_mul_left (a:=p)
    rw [Nat.mul_left_comm p (9*c+9),Nat.add_mul]
    rw [Nat.add_mul] at h₃
    omega

/-- Every suffix with n odd departures is available at an odd
physical input. Its first coordinate is a number of shortcut clocks. -/
def Suffixes (q Y u b s : Nat) : Prop :=
  ∀ k, k+2 ≤ q → ∃ t z c : Nat,
    2^t*(2^b*Y+u) = (9*3^k)*z+c ∧
    c ≤ 18*2^t ∧
    3^q*2^t ≤ (9*(9*3^k))*2^s ∧
    (∀ i ≤ 5, z/2^(b-i-2)%4 ≠ 3)

/-- Exact transport of the low part unless the new low part
already beats the growth factor by a full binary digit. -/
theorem gate {q X Y r u a b s C : Nat}
    (eq : 2^s*(2^b*Y+u) = 3^q*(2^b*X+r)+C)
    (hc : C ≤ 18*2^s) (hr : r < 2^a) (hu : 0 < u)
    (width : b=a+20) (suffix : Suffixes q Y u b s) :
    2^s*u = 3^q*r+C ∨ 2^(a+1)*3^q < 2^s*u := by
  by_cases big : 2^(a+1)*3^q < 2^s*u
  · exact Or.inr big
  left
  have small : 2^s*u ≤ 3^q*2^(a+1) := by rw [Nat.mul_comm (3^q)]; omega
  have L : 2^b = 1048576*2^a := by
    rw [width,Nat.pow_add,Nat.mul_comm]
  have h₁ : 9*(3^q*r+C) < 3^q*2^b := by
    have t := Nat.mul_le_mul_left (2^s) hu
    rw [Nat.mul_one] at t
    have v := Nat.mul_le_mul_left (3^q) (Nat.le_of_lt hr)
    rw [L,Nat.mul_left_comm _ 1048576]
    rw [Nat.pow_succ, Nat.mul_comm (2^a), Nat.mul_left_comm _ 2] at small
    have h0 := Nat.mul_pos (Nat.pow_pos (n:=q) (by decide : 0 < 3)) (Nat.two_pow_pos a)
    omega
  have h₂ : 9*(2^s*u) < 3^q*2^b := by
    rw [L,Nat.mul_left_comm _ 1048576]
    rw [Nat.pow_succ, Nat.mul_comm (2^a), Nat.mul_left_comm _ 2] at small
    have h0 := Nat.mul_pos (Nat.pow_pos (n:=q) (by decide : 0 < 3)) (Nat.two_pow_pos a)
    omega
  apply exact_of_divides eq h₁ h₂
  by_cases hdiv : 3^q ∣ 9*Y
  · exact hdiv
  obtain ⟨k,m,hk,hy,hm⟩ := peel hdiv
  obtain ⟨t,z,c,hz,c18,pre,miss⟩ := suffix k hk
  rw [hy] at hz
  have hpos : 0 < 3^q := Nat.pow_pos (by decide)
  have v : 2^t*u ≤ 81*(3^k*2^(a+1)) := by
    apply Nat.le_of_mul_le_mul_left _ hpos
    calc
      _ = (3^q*2^t)*u := by ac_rfl
      _ ≤ (9*(9*3^k))*2^s*u := Nat.mul_le_mul_right _ pre
      _ = (9*(9*3^k))*(2^s*u) := by ac_rfl
      _ ≤ (9*(9*3^k))*(3^q*2^(a+1)) := Nat.mul_le_mul_left _ small
      _ = 3^q*(81*(3^k*2^(a+1))) := by
        rw [show 81=9*9 by decide]
        ac_rfl
  have pos : 0 < 3^k := Nat.pow_pos (by decide)
  have v0 := Nat.mul_pos pos (Nat.two_pow_pos a)
  have v1 : 3^k*2^b = 1048576*(3^k*2^a) := by rw [L,Nat.mul_left_comm]
  rw [Nat.pow_succ, Nat.mul_comm (2^a), Nat.mul_left_comm (3^k) 2] at v
  have c0 : 2^t ≤ 2^t*u := by simpa using Nat.mul_le_mul_left (2^t) hu
  obtain ⟨i,hi,hit⟩ := suffix_hit hz hm (by omega) (by omega) (by omega)
  exact False.elim (miss i hi hit)

end Pointwise63Sparse

#print axioms Pointwise63Sparse.peel
#print axioms Pointwise63Sparse.suffix_hit
#print axioms Pointwise63Sparse.gate
