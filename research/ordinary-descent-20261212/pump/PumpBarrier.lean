import PumpCover

namespace OrdinaryDescent.Pump

/-- The rank almost maximizes the values on all smaller ternary units
along one binary pump, up to a constant independent of the exponent. -/
def Envelope (V : ℕ → ℤ) : Prop :=
  ∃ (f : ℕ → ℕ) (C : ℕ), Ray f ∧
    ∀ t x : ℕ, Unit x → x ≤ f t → V x ≤ V (f t)+C

theorem margin {a b : ℕ} (hab : a < b) (n : ℕ) :
    a^n*(a+n) ≤ b^n*a := by
  induction n with
  | zero => simp
  | succ n ih =>
    have aa : a*(a+(n+1)) ≤ (a+n)*b := by
      have hh := Nat.mul_le_mul_left (a+n) (show a+1 ≤ b by omega)
      nlinarith
    rw [pow_succ, pow_succ, mul_assoc]
    calc
      _ ≤ a^n*((a+n)*b) := Nat.mul_le_mul_left _ aa
      _ = a^n*(a+n)*b := by ring
      _ ≤ b^n*a*b := Nat.mul_le_mul_right b ih
      _ = _ := by ring

theorem separate {a b : ℕ} (ha : 0 < a) (hab : a < b)
    {n m : ℕ} (h : m*a ≤ n) : m*a^n ≤ b^n := by
  apply Nat.le_of_mul_le_mul_right _ ha
  calc
    _ = a^n*(m*a) := by ring
    _ ≤ a^n*(a+n) := Nat.mul_le_mul_left _ (by omega)
    _ ≤ _ := margin hab _

theorem stretch (V : ℕ → ℤ) (a b d K : ℕ) (ha : 0 < a) (hb : 0 < b)
    (drop : ∀ u, K ≤ u → V (b*u-d)+1 ≤ V (a*u-d))
    (n u : ℕ) (hu : K ≤ u) : V (b^n*u-d)+(n:ℤ) ≤ V (a^n*u-d) := by
  induction n generalizing u with
  | zero => simp
  | succ n ih =>
    have hh := ih (b*u) (hu.trans (Nat.le_mul_of_pos_left _ hb))
    have hp := drop (a^n*u) (hu.trans (Nat.le_mul_of_pos_left _ (Nat.pow_pos ha)))
    rw [pow_succ b,mul_assoc,pow_succ' a,mul_assoc]
    rw [show a^n*(b*u)=b*(a^n*u) by ring] at hh
    omega

theorem halve (V : ℕ → ℤ) (K L : ℕ)
    (drop : ∀ u, K ≤ u → V u ≤ V (2*u)+L)
    (e u : ℕ) (hu : K ≤ u) : V u ≤ V (2^e*u)+(e:ℤ)*L := by
  induction e with
  | zero => simp
  | succ e ih =>
    have h := drop (2^e*u) (hu.trans (Nat.le_mul_of_pos_left _ (Nat.pow_pos (show 0 < 2 by decide) : 0 < 2^e)))
    rw [pow_succ',mul_assoc, Nat.cast_succ,add_mul,one_mul]
    omega

theorem unshift (V : ℕ → ℤ) (a b d K L : ℕ)
    (he : Envelope V) (ha : 0 < a) (hab : a < b)
    (hb : ∃ s : ℕ, 0 < s ∧ b = 3^s) (hd : Unit d)
    (even : ∀ u, K ≤ u → V u ≤ V (2*u)+L)
    (odd : ∀ u, K ≤ u → V (b*u-d)+1 ≤ V (a*u-d)) : False := by
  obtain ⟨f,C,hf,hmax⟩ := he
  obtain ⟨e,cover⟩ := hf.cover hd
  obtain ⟨s,hs,hb⟩ := hb
  let n := C+e*L+1+(2^e+d+1)*a
  let h := K+d+1
  obtain ⟨t,ht⟩ := cover (s*(n+h))
  obtain ⟨v,hv⟩ := ht
  rw [pow_mul, ← hb,pow_add, mul_assoc] at hv
  have hd' : 0 < d := by unfold Unit at hd; omega
  have hv' : 0 < v := by
    by_contra! e'
    have : v=0 := by omega
    rw [this,mul_zero,mul_zero] at hv
    omega
  have two : 2 ≤ b := by omega
  have bp : 0 < b := by omega
  let u := b^h*v
  have large : K+d < u := by
    have z : ∀ l : ℕ, l < b^l := by
      intro l
      induction l with
      | zero => simp
      | succ l ih =>
        rw [pow_succ]
        nlinarith
    have zz := (z h).trans_le (Nat.le_mul_of_pos_right (b^h) hv')
    unfold h at zz
    exact lt_trans (by omega) zz
  have unitx : Unit (a^n*u-d) := by
    have high : d ≤ a^n*u := le_trans (by omega : d ≤ u)
      (Nat.le_mul_of_pos_left _ (Nat.pow_pos ha))
    have tr : 3 ∣ b := by rw [hb]; exact dvd_pow_self _ (by omega)
    have du : 3 ∣ a^n*u := dvd_mul_of_dvd_right
      (dvd_mul_of_dvd_left (dvd_pow tr (show h≠0 by unfold h; omega)) v) _
    unfold Unit
    intro hx
    rw [Nat.dvd_iff_mod_eq_zero] at du
    unfold Unit at hd
    omega
  have bound : a^n*u ≤ f t := by
    have z := separate ha hab (show (2^e+d+1)*a ≤ n by unfold n; omega)
    have w := Nat.mul_le_mul_right u z
    change 2^e*f t+d=b^n*u at hv
    have ww : 0 < a^n*u := Nat.mul_pos (Nat.pow_pos ha) (by omega)
    rw [mul_assoc] at w
    apply Nat.le_of_mul_le_mul_left _ (by exact Nat.pow_pos (show 0 < 2 by decide) : 0 < 2^e)
    nlinarith
  have y := hmax t _ unitx (le_trans (Nat.sub_le _ _) bound)
  have low : K ≤ f t := le_trans
      (le_trans (by omega : K ≤ u) (Nat.le_mul_of_pos_left _ (Nat.pow_pos ha))) bound
  have hh := halve V K L even e _ low
  have z := stretch V a b d K ha bp odd n u (by omega)
  change 2^e*f t+d=b^n*u at hv
  rw [← hv, Nat.add_sub_cancel] at z
  unfold n at *
  omega

#print axioms unshift
end OrdinaryDescent.Pump
