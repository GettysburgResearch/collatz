import Std

/-!
A local certificate for adjacent ones in three successive odd states
and a quantitative ratio gain for a positive truncated residue.
The global counting argument is in Pointwise63Absolute.md.
-/

namespace Pointwise63Adjacent

/-- No adjacent ones wholly inside the closed band of bit positions [A,B]. -/
def Avoid (x A B : Nat) : Prop :=
  ∀ i, A ≤ i → i < B → x / 2^i % 4 ≠ 3

/-- The five low bits have no adjacent ones. -/
abbrev Sparse (x : Nat) : Prop :=
  x%4 ≠ 3 ∧ x/2%4 ≠ 3 ∧ x/4%4 ≠ 3 ∧ x/8%4 ≠ 3

theorem sparse_of_avoid {x A B i : Nat}
    (h : Avoid x A B) (ha : A ≤ i) (hb : i+4 ≤ B) : Sparse (x / 2^i) := by
  have e (k : Nat) (hk : k ≤ 3) : x / 2^i / 2^k % 4 ≠ 3 := by
    rw [Nat.div_div_eq_div_mul, ← Nat.pow_add]
    exact h _ (by omega) (by omega)
  exact ⟨h _ ha (by omega), e 1 (by decide), e 2 (by decide), e 3 (by decide)⟩

theorem strip (a b : Nat) : Sparse (a+32*b) ↔ Sparse a := by
  unfold Sparse
  omega

theorem strip_bit (a b : Nat) : (a+32*b)/8%2 = a/8%2 := by
  omega

set_option maxRecDepth 2048 in
theorem five_table : ∀ a : Fin 32, ∀ d e : Fin 3,
    Sparse a → Sparse (3*a.val+d.val) →
    Sparse (3*(3*a.val+d.val)+e.val) → (3*a.val+d.val)/8%2 = 0 := by decide

/-- Full high quotients are used here, so the local carry is the
only unknown left after multiplication by three. -/
theorem five_bits {a b c d e : Nat} (ha : Sparse a) (hb : Sparse b)
    (hc : Sparse c) (hd : d < 3) (he : e < 3)
    (h₁ : b = 3*a+d) (h₂ : c = 3*b+e) : b/8%2 = 0 := by
  let k := a/32
  let r := a%32
  have ah : a = r+32*k := (Nat.mod_add_div a 32).symm
  have bh : b = 3*r+d + 32*(3*k) := by omega
  have ch : c = 3*(3*r+d)+e + 32*(9*k) := by omega
  rw [ah,strip] at ha
  rw [bh,strip] at hb
  rw [ch,strip] at hc
  rw [bh,strip_bit]
  exact five_table ⟨r,Nat.mod_lt _ (by decide)⟩ ⟨d,hd⟩ ⟨e,he⟩ ha hb hc

/-- Shift the bit cut by the full number of physical halvings. -/
theorem carry {x y s : Nat} (step : 2^s*y = 3*x+1) (i : Nat) :
    ∃ d, d < 3 ∧ y / 2^i = 3 * (x / 2^(s+i)) + d := by
  have pos : 0 < 2^(s+i) := Nat.two_pow_pos _
  have h : 3*x+1 = 3*(x % 2^(s+i))+1 + 2^(s+i)*(3*(x / 2^(s+i))) := by
    rw [Nat.mul_left_comm (2^(s+i)) 3]
    have hx := Nat.mod_add_div x (2^(s+i))
    omega
  refine ⟨(3*(x % 2^(s+i))+1) / 2^(s+i), ?_, ?_⟩
  · rw [Nat.div_lt_iff_lt_mul pos]
    have hm := Nat.mod_lt x pos
    omega
  · rw [← Nat.mul_div_mul_left y (2^i) (Nat.two_pow_pos s),
      ← Nat.pow_add, step, h, Nat.add_mul_div_left _ _ pos, Nat.add_comm]

/-- In the overlap of three shifted five-bit cuts, the bit at offset
three of the middle state has to vanish. -/
theorem middle_zero {x y z s t A B i : Nat}
    (step₁ : 2^s*y = 3*x+1) (step₂ : 2^t*z = 3*y+1)
    (hx : Avoid x A B) (hy : Avoid y A B) (hz : Avoid z A B)
    (ha : A+t ≤ i) (hb : s+i+4 ≤ B) : y / 2^(i+3) % 2 = 0 := by
  obtain ⟨d,hd,h₁⟩ := carry step₁ i
  obtain ⟨e,he,h₂⟩ := carry step₂ (i-t)
  rw [Nat.add_sub_of_le (by omega : t ≤ i)] at h₂
  rw [Nat.pow_add, ← Nat.div_div_eq_div_mul]
  exact five_bits (sparse_of_avoid hx (by omega) hb)
    (sparse_of_avoid hy (by omega) (by omega))
    (sparse_of_avoid hz (by omega) (by omega)) hd he h₁ h₂

theorem mod_small {x a b : Nat} (hab : a ≤ b)
    (hz : ∀ j, a ≤ j → j < b → x / 2^j % 2 = 0) : x % 2^b < 2^a := by
  induction b with
  | zero =>
    have : a=0 := by omega
    subst a
    exact Nat.mod_lt _ (Nat.two_pow_pos _)
  | succ b ih =>
    by_cases h : a ≤ b
    · rw [Nat.mod_pow_succ, hz b h (by omega), Nat.mul_zero, Nat.add_zero]
      exact ih h (fun j ha hb => hz j ha (by omega))
    · have : a=b+1 := by omega
      subst a
      exact Nat.mod_lt _ (Nat.two_pow_pos _)

/-- A middle state with both neighbouring coasts at most R has
a small positive low part whenever that state is odd. -/
theorem low_part {x y z s t A B R a b : Nat}
    (step₁ : 2^s*y = 3*x+1) (step₂ : 2^t*z = 3*y+1)
    (hx : Avoid x A B) (hy : Avoid y A B) (hz : Avoid z A B)
    (hs : s ≤ R) (ht : t ≤ R)
    (ha : A+R+3 ≤ a) (hb : b+R ≤ B) (hab : a ≤ b) :
    y % 2^b < 2^a := by
  apply mod_small hab
  intro j hj hj'
  have h := middle_zero (i:=j-3) step₁ step₂ hx hy hz (by omega) (by omega)
  rwa [Nat.sub_add_cancel (by omega : 3 ≤ j)] at h


/-- A positive affine numerator that fits below the modulus cannot
be reduced by wrapping in the next low part. -/
theorem no_wrap {x y U V C L : Nat} (eq : U*y = V*x+C)
    (h : V*(x%L)+C < L) : V*(x%L)+C ≤ U*(y%L) := by
  calc
    _ = (V*(x%L)+C)%L := (Nat.mod_eq_of_lt h).symm
    _ = (U*(y%L))%L := by
      rw [Nat.mul_mod_mod,eq,← Nat.mod_add_mod _ L C,
        Nat.mul_mod_mod,Nat.mod_add_mod]
    _ ≤ _ := Nat.mod_le _ _

/-- Quantitative increase of the low-to-physical ratio. -/
theorem ratio_gain {x y r u U V C L : Nat} (pos : 0 < U)
    (hc : 0 < C) (eq : U*y = V*x+C)
    (small : 2*r ≤ x) (bound : V*r+C < L) (next : V*r+C ≤ U*u) :
    (2*L+1)*(r*y) ≤ 2*L*(u*x) := by
  have e : U*(r*y) = (V*r)*x + C*r := by
    rw [Nat.mul_left_comm, eq, Nat.mul_add]
    ac_rfl
  have h₁ : U*(r*y) ≤ L*x := by
    calc
      _ = V*r*x+C*r := e
      _ ≤ V*r*x+C*x := Nat.add_le_add_left (Nat.mul_le_mul_left C (by omega)) _
      _ = (V*r+C)*x := (Nat.add_mul _ _ _).symm
      _ ≤ _ := Nat.mul_le_mul_right x (by omega)
  have h₂ : 2*(U*(r*y)) + x ≤ 2*(U*(u*x)) := by
    have b := Nat.mul_le_mul_right x next
    rw [Nat.add_mul,Nat.mul_assoc U] at b
    have cx : x ≤ C*x := by simpa using Nat.mul_le_mul_right x hc
    have cr := Nat.mul_le_mul_left C small
    rw [Nat.mul_left_comm C 2] at cr
    omega
  have h₃ := Nat.mul_le_mul_left L h₂
  rw [Nat.mul_add, Nat.mul_left_comm L 2, Nat.mul_left_comm L 2] at h₃
  apply Nat.le_of_mul_le_mul_left _ pos
  rw [Nat.add_one_mul, Nat.mul_add]
  rw [show U*(2*L*(r*y)) = 2*(L*(U*(r*y))) by ac_rfl,
      show U*(2*L*(u*x)) = 2*(L*(U*(u*x))) by ac_rfl]
  omega

/-- A gap with at most two long-coast incidences per run has
only O(R) odd departures if it is short enough to matter. -/
theorem clock_bound {A R a q s : Nat} (hr : 16 ≤ R) (ha : A ≤ R*R)
    (size : a = A+R+3) (qbound : q*R ≤ R+2*s)
    (short : s ≤ a+2*q+1) : q ≤ 4*R+8 := by
  have scale := Nat.mul_le_mul_left q (show 8 ≤ R by omega)
  rw [Nat.mul_comm q 8] at scale
  apply Nat.le_of_mul_le_mul_right _ (by omega : 0 < R)
  rw [Nat.add_mul, Nat.mul_assoc]
  omega

theorem fits {A R a b q s r C : Nat} (hr : 16 ≤ R) (ha : A ≤ R*R)
    (size : a = A+R+3) (top : b = a+20*R) (qbound : q*R ≤ R+2*s)
    (short : s ≤ a+2*q+1) (low : r < 2^a) (offset : C ≤ 2^s*3^q) :
    3^q*r+C < 2^b := by
  have hq := clock_bound hr ha size qbound short
  have hpow : 3^q ≤ 2^(2*q) := by
    rw [Nat.pow_mul]
    exact Nat.pow_le_pow_left (by decide) q
  have v : 3^q*r ≤ 2^(a+4*q+1) := by
    calc
      _ ≤ 2^(2*q) * 2^a := Nat.mul_le_mul hpow (by omega)
      _ = 2^(2*q+a) := (Nat.pow_add _ _ _).symm
      _ ≤ _ := Nat.pow_le_pow_right (by decide) (by omega)
  have c : C ≤ 2^(a+4*q+1) := by
    calc
      _ ≤ 2^s * 3^q := offset
      _ ≤ 2^s * 2^(2*q) := Nat.mul_le_mul_left _ hpow
      _ = 2^(s+2*q) := (Nat.pow_add _ _ _).symm
      _ ≤ _ := Nat.pow_le_pow_right (by decide) (by omega)
  have lim : 2^(a+4*q+1+1) < 2^b := Nat.pow_lt_pow_right (by decide) (by omega)
  rw [Nat.pow_succ] at lim
  omega

theorem short_gain {A R a b q s C x y : Nat}
    (hr : 16 ≤ R) (ha : A ≤ R*R) (size : a = A+R+3)
    (top : b = a+20*R) (qbound : q*R ≤ R+2*s)
    (short : s ≤ a+2*q+1) (low : x%2^b < 2^a)
    (offset : C ≤ 2^s*3^q) (pos : 0 < C) (eq : 2^s*y = 3^q*x+C)
    (high : 2^b ≤ x) :
    (2*2^b+1)*((x%2^b)*y) ≤ 2*2^b*((y%2^b)*x) := by
  have h := fits hr ha size top qbound short low offset
  have bound : 2^(a+1) ≤ 2^b := Nat.pow_le_pow_right (by decide) (by omega)
  rw [Nat.pow_succ] at bound
  exact ratio_gain (Nat.two_pow_pos _) pos eq (by omega) h (no_wrap eq h)

end Pointwise63Adjacent

#print axioms Pointwise63Adjacent.low_part
#print axioms Pointwise63Adjacent.short_gain
