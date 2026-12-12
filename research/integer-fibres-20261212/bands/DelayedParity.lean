import Std

/-!
Under the rounding bound at an earlier date, the preceding d actual
shortcut parities determine the next one. The multiplier D can be
the odd part after cancelling a common power of two. See DELAY.md.
-/

namespace DelayedParity

def step (x : Nat) := if x % 2 = 0 then x/2 else (3*x+1)/2

def orbit (x : Nat) : Nat → Nat
  | 0 => x
  | j+1 => step (orbit x j)

theorem twice (x : Nat) : 2 * step x = 3^(x%2)*x + x%2 := by
  unfold step
  split
  next h => rw [h]; simp; omega
  next h => rw [show x%2=1 by omega]; simp; omega

theorem common {x y d : Nat}
    (h : ∀ j, j < d → orbit x j % 2 = orbit y j % 2) :
    ∃ q c : Nat,
       2^d * orbit x d = 3^q*x + c ∧ 2^d * orbit y d = 3^q*y + c := by
  induction d with
  | zero => exact ⟨0,0,by simp [orbit],by simp [orbit]⟩
  | succ d ih =>
    obtain ⟨q,c,hx,hy⟩ := ih (fun j hj => h j (by omega))
    let e := orbit x d % 2
    refine ⟨e+q,3^e*c + 2^d*e,?_,?_⟩
    · rw [orbit,Nat.pow_succ,Nat.mul_assoc,twice,Nat.mul_add,
        Nat.mul_left_comm (2^d),hx,Nat.mul_add,Nat.pow_add,Nat.mul_assoc (3^e),
        Nat.add_assoc]
    · rw [orbit,Nat.pow_succ,Nat.mul_assoc,twice,← h d (by omega),Nat.mul_add,
        Nat.mul_left_comm (2^d),hy,Nat.mul_add,Nat.pow_add,Nat.mul_assoc (3^e),
        Nat.add_assoc]

def Aligned (D M x : Nat) :=
  ∃ u : Nat, 2*(D*x)<4*(M*u)+M ∧ 4*(M*u)<2*(D*x)+M

theorem cancel_bit {D M x y k : Nat} (hD : Nat.Coprime 2 D)
    (hx : Aligned D M x) (hy : Aligned D M y)
    (hk : x = y + M*k) : 2 ∣ k := by
  obtain ⟨u,ux,xu⟩ := hx
  obtain ⟨v,vy,yv⟩ := hy
  rw [hk,Nat.mul_add,Nat.mul_left_comm D M] at ux xu
  have h₁ : M*(D*k+2*v)<M*(2*u+1) := by
    rw [Nat.mul_add,Nat.mul_add M (2*u),Nat.mul_one,
      Nat.mul_left_comm M 2,Nat.mul_left_comm M 2 u]
    omega
  have h₂ : M*(2*u)<M*(D*k+2*v+1) := by
    rw [Nat.mul_add,Nat.mul_add,Nat.mul_one,
      Nat.mul_left_comm M 2,Nat.mul_left_comm M 2 v]
    omega
  have ha := Nat.lt_of_mul_lt_mul_left h₁
  have hb := Nat.lt_of_mul_lt_mul_left h₂
  apply hD.dvd_of_dvd_mul_left
  omega

theorem ordered {D x y d : Nat} (hD : Nat.Coprime 2 D) (ho : y ≤ x)
    (hx : Aligned D (2^d) x) (hy : Aligned D (2^d) y)
    (h : ∀ j, j < d → orbit x j % 2 = orbit y j % 2) :
    orbit x d % 2 = orbit y d % 2 := by
  obtain ⟨q,c,h₁,h₂⟩ := common h
  have hc := ((show Nat.Coprime 2 3 by decide).pow_left d).pow_right q
  have hp : 2^d ∣ x-y := by
    apply hc.dvd_of_dvd_mul_left
    rw [Nat.mul_sub]
    have he : 3^q*x-3^q*y=2^d*orbit x d-2^d*orbit y d := by omega
    rw [he,← Nat.mul_sub]
    exact Nat.dvd_mul_right _ _
  obtain ⟨k,hk⟩ := hp
  have eq : x=y+2^d*k := by omega
  obtain ⟨z,hz⟩ := cancel_bit hD hx hy eq
  have he : orbit x d = orbit y d + 2*(3^q*z) := by
    apply Nat.eq_of_mul_eq_mul_left (Nat.two_pow_pos d)
    rw [Nat.mul_add,h₁,h₂,eq,Nat.mul_add,hz,Nat.mul_left_comm (3^q) (2^d),
      Nat.mul_left_comm (3^q) 2]
    omega
  omega

theorem predict {D x y d : Nat} (hD : Nat.Coprime 2 D)
    (hx : Aligned D (2^d) x) (hy : Aligned D (2^d) y)
    (h : ∀ j, j < d → orbit x j % 2 = orbit y j % 2) :
    orbit x d % 2 = orbit y d % 2 := by
  rcases Nat.le_total y x with hxy | hyx
  · exact ordered hD hxy hx hy h
  · exact (ordered hD hyx hy hx (fun j hj => (h j hj).symm)).symm

#print axioms common
#print axioms cancel_bit
#print axioms predict

end DelayedParity
