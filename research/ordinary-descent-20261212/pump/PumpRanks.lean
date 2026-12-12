import PumpMachine

namespace OrdinaryDescent.Pump
namespace Machine
variable {Q : Type} [Fintype Q] {V : ℕ → ℤ} (A : Machine Q V)

omit [Fintype Q] in
theorem clock (n : ℕ) :
    ∃ i j v, Walk A.arc i j n v ∧ V (2^n) ≤ v+A.M := by
  obtain ⟨i,j,l,v,h,g,p,s⟩ := A.upper _ (two_unit n)
  have lo := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp h
  have hi : n < l+1 := by
    by_contra! e
    have bad := Nat.pow_le_pow_right (by decide : 0<2) e
    omega
  have : l=n := by omega
  subst l
  exact ⟨i,j,v,p,s⟩

include A
theorem envelope (floor : ∀ x, Unit x → 0 ≤ V x) : Envelope V := by
  obtain ⟨_,_,_,p,_⟩ := A.clock (Fintype.card Q)
  obtain ⟨_,_,_,hl,hb,q,_⟩ := p.cut le_rfl
  obtain ⟨_,hr,_⟩ := ratio q hl hb
  obtain ⟨r,rc,top⟩ := best A.cap hr
  let C : ℤ := Fintype.card Q*(scale Q*A.M+r.natAbs)+scale Q*A.M
  have estimate {i j : Q} {l : ℕ} {w : ℤ} (p : Walk A.arc i j l w)
      {v : ℤ} (g : v ≤ w + A.M) : scale Q*v ≤ l*r+C := by
    have hh := control A.cap top _ p
    have gg := mul_le_mul_of_nonneg_left g (le_of_lt (scale_pos (Q:=Q)))
    unfold C
    linarith
  have nonneg : 0 ≤ r := by
    by_contra! e
    let n := C.natAbs+1
    obtain ⟨i,j,w,t,hi⟩ := A.clock n
    have h := estimate t hi
    have h0 := mul_nonneg (le_of_lt (scale_pos (Q:=Q))) (floor _ (two_unit n))
    have h1 := mul_le_mul_of_nonneg_left (show r ≤ -1 by omega) (Int.natCast_nonneg n)
    have h2 : C < (n:ℤ) := by unfold n; omega
    linarith
  obtain ⟨_,l,w,cyc,hp,_,eq⟩ := rc
  obtain ⟨f,B,H,ray,info⟩ := A.cycle hp cyc
  let D := C+(H:ℤ)*r-scale Q*B
  refine ⟨f,D.natAbs,ray,fun t x hx ht => ?_⟩
  obtain ⟨lo,g⟩ := info t
  obtain ⟨i,j,n,s,hn,_,path,hs⟩ := A.upper _ hx
  have len : n ≤ H+l*t := by
    by_contra! e
    have z := Nat.pow_le_pow_right (by decide : 0<2) (show H+l*t+1 ≤ n by omega)
    omega
  have up := estimate path hs
  have add := mul_le_mul_of_nonneg_right (Int.ofNat_le.mpr len) nonneg
  rw [Nat.cast_add,Nat.cast_mul] at add
  have eq' := congrArg (fun a : ℤ => a*t) eq
  have low := mul_le_mul_of_nonneg_left g (le_of_lt (scale_pos (Q:=Q)))
  have last : scale Q*(V x-V (f t)) ≤ D := by
    unfold D
    linarith
  by_contra! e
  have zz := mul_le_mul_of_nonneg_right
    (show 1 ≤ scale Q by exact scale_pos) (show 0 ≤ V x - V (f t) by omega)
  omega

theorem obstruction (floor : ∀ x, Unit x → 0 ≤ V x)
    (a b d K L : ℕ) (ha : 0 < a) (hab : a < b)
    (hb : ∃ s : ℕ, 0 < s ∧ b = 3^s) (hd : Unit d)
    (even : ∀ u, K ≤ u → V u ≤ V (2*u)+L)
    (odd : ∀ u, K ≤ u → V (b*u-d)+1 ≤ V (a*u-d)) : False :=
  unshift V a b d K L (A.envelope floor) ha hab hb hd even odd

theorem seven (floor : ∀ x, Unit x → 0 ≤ V x)
    (K L : ℕ) (even : ∀ u, K ≤ u → V u ≤ V (2*u)+L)
    (odd : ∀ u, K ≤ u → V (9*u-5)+1 ≤ V (8*u-5)) : False :=
  A.obstruction floor 8 9 5 K L (by decide) (by decide) ⟨2,by decide,rfl⟩
    (by unfold Unit; decide) even odd

#print axioms envelope
#print axioms obstruction
#print axioms seven
end Machine
end OrdinaryDescent.Pump
