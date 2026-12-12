import PumpRanks

/-! A repeated expanding block specified only by its two clocks
and positive offset. The two ends can be padded by runs of zeros. -/
namespace OrdinaryDescent.Pump

theorem Ray.scale {f : ℕ → ℕ} (s : Ray f) {a : ℕ} (ha : Unit a) :
    Ray (fun t => a*f t) := by
  have hp : 0<a := by unfold Unit at ha; omega
  obtain ⟨d,l,hd,p⟩ := s.geometric
  refine ⟨unit_mul ha s.start,fun t => Nat.mul_pos hp (s.positive t),
    ⟨a*d,l,Nat.mul_pos hp hd,fun n => ?_⟩⟩
  rw [p]
  ring

theorem block_chain (V : ℕ → ℤ) (a b d c K : ℕ) (ha : 0<a) (hd : 0<d)
    (dif : a+d=b)
    (drop : ∀ x y, K≤x → a*y=b*x+c → V y+1 ≤ V x)
    (n u y : ℕ) (hu : c+d*K < u) (hy : d*y+c=b^n*u) :
    ∃ x : ℕ, d*x+c=a^n*u ∧ V y+(n:ℤ) ≤ V x := by
  induction n generalizing u y with
  | zero => exact ⟨y,by simpa using hy,by simp⟩
  | succ n ih =>
    let r := b^n*u
    rw [pow_succ',mul_assoc] at hy
    change d*y+c=b*r at hy
    have low : u ≤ r := Nat.le_mul_of_pos_left _ (Nat.pow_pos (by omega : 0 < b))
    have big : c+d*K < a*r := lt_of_lt_of_le hu (low.trans (Nat.le_mul_of_pos_left _ ha))
    have lt : r ≤ y := by
      rw [← dif,add_mul] at hy
      by_contra! h
      have k := Nat.mul_lt_mul_of_pos_left h hd
      omega
    let z := y-r
    have yz : y=z+r := (Nat.sub_add_cancel lt).symm
    have hz : d*z+c=a*r := by
      rw [yz,mul_add,← dif,add_mul] at hy
      omega
    have hk : K≤z := by
      by_contra! e
      have g := Nat.mul_lt_mul_of_pos_left e hd
      omega
    have vv := drop z y hk (by
      rw [yz,← dif]
      nlinarith only [hz])
    have hh : d*z+c=b^n*(a*u) := by rw [hz]; unfold r; ring
    obtain ⟨x,hx,hv⟩ := ih (a*u) z
      (hu.trans_le (Nat.le_mul_of_pos_left _ ha)) hh
    refine ⟨x,?_,by omega⟩
    rw [hx,pow_succ,mul_assoc]

theorem affine (V : ℕ → ℤ) (a b c K L : ℕ)
    (he : Envelope V) (ha : 0<a) (hab : a<b)
    (hb : ∃ q : ℕ, 0 < q ∧ b = 3^q) (hua : Unit a) (huc : Unit c)
    (even : ∀ u, K≤u → V u ≤ V (2*u)+L)
    (drop : ∀ x y, K≤x → a*y=b*x+c → V y+1 ≤ V x) : False := by
  let d := b-a
  have hd : 0<d := Nat.sub_pos_of_lt hab
  have dif : a+d=b := by unfold d; omega
  obtain ⟨q,hq,hb⟩ := hb
  have bp : 0<b := by omega
  have b3 : 3 ∣ b := by rw [hb]; exact dvd_pow_self _ (by omega)
  have ud : Unit d := by
    unfold Unit at *
    rw [Nat.dvd_iff_mod_eq_zero] at b3
    omega
  obtain ⟨f,C,hf,hmax⟩ := he
  obtain ⟨e,cover⟩ := (hf.scale ud).cover huc
  let n := C+e*L+1+(2^e+c+1)*a
  let h := c+d*K+1
  obtain ⟨t,ht⟩ := cover (q*(n+h))
  obtain ⟨v,hv⟩ := ht
  rw [pow_mul, ← hb,pow_add, mul_assoc] at hv
  have cp : 0<c := by unfold Unit at huc; omega
  have vp : 0<v := by
    by_contra! e'
    have : v=0 := by omega
    rw [this,mul_zero,mul_zero] at hv
    omega
  let u := b^h*v
  have large : c+d*K < u := by
    have z := (Nat.lt_pow_self (n:=h) (show 1<b by omega)).trans_le
      (Nat.le_mul_of_pos_right _ vp)
    unfold u h at *
    omega
  have endpt : d*(2^e*f t)+c=b^n*u := by
    rw [show d*(2^e*f t)=2^e*(d*f t) by ring]; exact hv
  obtain ⟨x,hx,hs⟩ := block_chain V a b d c K ha hd dif drop n u _ large endpt
  have vx : Unit x := by
    have uu : 3 ∣ a^n*u := dvd_mul_of_dvd_right
      (dvd_mul_of_dvd_left (dvd_pow b3 (show h≠0 by unfold h; omega)) v) _
    unfold Unit
    intro z
    have ux := dvd_mul_of_dvd_right (Nat.dvd_iff_mod_eq_zero.mpr z) d
    unfold Unit at huc
    rw [Nat.dvd_iff_mod_eq_zero] at uu ux
    omega
  have xlow : K ≤ x := by
    have z := large.trans_le (Nat.le_mul_of_pos_left u (Nat.pow_pos ha) : u ≤ a^n*u)
    by_contra! hlt
    have r := Nat.mul_lt_mul_of_pos_left hlt hd
    omega
  have xhigh : x ≤ f t := by
    have z := separate ha hab (show (2^e+c+1)*a ≤ n by unfold n; omega)
    have w := Nat.mul_le_mul_right u z
    rw [mul_assoc,← endpt,← hx] at w
    by_contra! bad
    have gt := Nat.mul_lt_mul_of_pos_left bad hd
    have gt' := Nat.mul_lt_mul_of_pos_left gt (Nat.pow_pos (by decide : 0<2) : 0<2^e)
    have w1 : (2^e+1)*(d*x+c) ≤ d*(2^e*f t)+c :=
      (Nat.mul_le_mul_right _ (by omega : 2^e+1 ≤ 2^e+c+1)).trans w
    rw [add_mul,one_mul,mul_add,show d*(2^e*f t)=2^e*(d*f t) by ring] at w1
    omega
  have comp := hmax t x vx xhigh
  have hh := halve V K L even e _ (xlow.trans xhigh)
  unfold n at hs
  omega

#print axioms block_chain
#print axioms affine
end OrdinaryDescent.Pump
