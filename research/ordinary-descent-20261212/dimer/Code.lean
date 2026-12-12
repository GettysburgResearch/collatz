import TwoBranch
import Mathlib.Tactic.NormNum

/-! Exact coverage of a binary word by an affine class, its low-bit
endpoint bound and the loss-of-slope certificate. -/

namespace OrdinaryDescent.TwoBranch

inductive Word
  | nil
  | u (w : Word)
  | v (w : Word)

namespace Word

def bits : Word → ℕ
  | nil => 0
  | u w => w.bits + 2
  | v w => w.bits + 3

def trits : Word → ℕ
  | nil => 0
  | u w => w.trits + 1
  | v w => w.trits + 2

def realize : Word → ℕ → ℕ → Prop
  | nil,x,y => y = x
  | u w,x,y => ∃ b, w.realize x (4*b) ∧ y = 3*b
  | v w,x,y => ∃ b, w.realize x (8*b+7) ∧ y = 9*b+8

def stays : Word → Prop
  | nil => True
  | u w | v w => w.stays ∧ 2^w.bits ≤ (3:ℕ)^w.trits

theorem newDigit (a d m b : ℕ) (hm : 0 < m) (hr : a*a ≡ 1 [MOD m]) :
    ∃ z, z < m ∧ ∀ t : ℕ, (d+a*t) % m = b % m ↔ ∃ k, t = z + m*k := by
  let r := a
  have h := (Nat.coprime_of_mul_modEq_one a hr).symm
  suffices ∃ z, z < m ∧ d+a*z ≡ b [MOD m] by
    obtain ⟨z,hz,hd⟩ := this
    refine ⟨z,hz,fun t => ?_⟩
    change d+a*t ≡ b [MOD m] ↔ _
    constructor
    · intro ht
      have he : a*t ≡ a*z [MOD m] := Nat.ModEq.add_left_cancel' d (ht.trans hd.symm)
      have he' : t ≡ z [MOD m] := Nat.ModEq.cancel_left_of_coprime h he
      exact ⟨t/m,by conv_lhs => rw [← Nat.mod_add_div t m, he', Nat.mod_eq_of_lt hz]⟩
    · rintro ⟨k,rfl⟩
      have he : z + m*k ≡ z [MOD m] := by simp [Nat.ModEq]
      exact ((he.mul_left a).add_left d).trans hd
  let v := b + (m-1)*d
  refine ⟨(r*v)%m,Nat.mod_lt _ hm,?_⟩
  have hp : a*((r*v)%m) ≡ v [MOD m] := by
    have he : (r*v)%m ≡ r*v [MOD m] := by simp [Nat.ModEq]
    apply (he.mul_left a).trans
    rw [←mul_assoc]
    simpa [r] using hr.mul_right v
  apply (hp.add_left d).trans
  have he : d+v = b+m*d := by
    dsimp [v]
    have hf : m = (m-1)+1 := by omega
    rw [show m*d = ((m-1)+1)*d by rw [←hf]]
    ring
  rw [he]
  simp [Nat.ModEq]

theorem sqinv (j m : ℕ) (hm : 9 ≡ 1 [MOD m]) :
    3^j*3^j ≡ 1 [MOD m] := by
  rw [← mul_pow]
  simpa using hm.pow j

theorem extend (r d b a m n c f : ℕ) (hr : r < b) (hd : d < a)
    (ha : a*a ≡ 1 [MOD m]) (hc : c < m) (hf : f < n) :
    ∃ r' d', r' < b*m ∧ d' < a*n ∧ ∀ x y,
    (∃ i t, (x = r+b*t ∧ m*i+c = d+a*t) ∧ y = n*i+f) ↔
    ∃ k, x = r'+b*m*k ∧ y = d'+a*n*k := by
  obtain ⟨z,hz,hfull⟩ := newDigit a d m c (by omega) ha
  have hm := (hfull z).mpr ⟨0,by simp⟩
  rw [Nat.mod_eq_of_lt hc] at hm
  let u := (d+a*z)/m
  have hdu : d+a*z=m*u+c := by
    have hx := Nat.mod_add_div (d+a*z) m
    rw [hm] at hx
    dsimp [u]; omega
  have hu : u < a := by
    apply Nat.lt_of_mul_lt_mul_left (a:=m)
    nlinarith [Nat.mul_le_mul_left a (show z+1≤m by omega)]
  refine ⟨r+b*z,n*u+f,?_,?_,?_⟩
  · nlinarith [Nat.mul_le_mul_left b (show z+1≤m by omega)]
  · nlinarith [Nat.mul_le_mul_left n (show u+1≤a by omega)]
  intro x y
  constructor
  · rintro ⟨i,t,⟨rfl,hi⟩,rfl⟩
    obtain ⟨k,rfl⟩ := (hfull t).mp (by rw [←hi]; simp)
    have hi' : i = u + a*k := by
      apply Nat.eq_of_mul_eq_mul_left (show 0 < m by omega)
      nlinarith
    rw [hi']
    exact ⟨k,by ring,by ring⟩
  · rintro ⟨k,rfl,rfl⟩
    exact ⟨u+a*k,z+m*k,⟨by ring,by nlinarith⟩,by ring⟩

theorem code (w : Word) :
    ∃ r d, r < 2^w.bits ∧ d < 3^w.trits ∧ ∀ x y,
      w.realize x y ↔ ∃ t, x = r+2^w.bits*t ∧ y = d+3^w.trits*t := by
  induction w with
  | nil =>
    refine ⟨0,0,by decide,by decide,?_⟩
    simp [bits,trits,realize]
  | u w ih =>
    obtain ⟨r,d,hr,hd,he⟩ := ih
    obtain ⟨R,D,hR,hD,he'⟩ :=
      extend r d _ _ 4 3 0 0 hr hd (sqinv _ _ (by decide)) (by decide) (by decide)
    refine ⟨R,D,?_,?_,?_⟩
    · rwa [bits,pow_add]
    · rwa [trits,pow_add]
    intro x y
    rw [bits,trits,pow_add,pow_add,realize]
    change _ ↔ ∃ k, x=R+2^w.bits*4*k ∧ y=D+3^w.trits*3*k
    rw [←he']
    simp_rw [he]
    simp [exists_and_right]
  | v w ih =>
    obtain ⟨r,d,hr,hd,he⟩ := ih
    obtain ⟨R,D,hR,hD,he'⟩ :=
      extend r d _ _ 8 9 7 8 hr hd (sqinv _ _ (by decide)) (by decide) (by decide)
    refine ⟨R,D,?_,?_,?_⟩
    · rwa [bits,pow_add]
    · rwa [trits,pow_add]
    intro x y
    rw [bits,trits,pow_add,pow_add,realize]
    change _ ↔ ∃ k, x=R+2^w.bits*8*k ∧ y=D+3^w.trits*9*k
    rw [←he']
    simp_rw [he]
    simp [exists_and_right]

theorem small_unique {w : Word} {x y x' y' : ℕ} (hx : w.realize x y)
    (hx' : w.realize x' y') (h : x < 2^w.bits) (h' : x' < 2^w.bits) :
    x=x' ∧ y=y' ∧ y < 3^w.trits := by
  obtain ⟨r,d,_,hd,he⟩ := code w
  obtain ⟨t,rfl,rfl⟩ := (he x y).mp hx
  obtain ⟨s,rfl,rfl⟩ := (he x' y').mp hx'
  have ht : t = 0 := by by_contra hh; nlinarith [Nat.mul_le_mul_left (2^w.bits) (show 1 ≤ t by omega)]
  have hs : s = 0 := by by_contra hh; nlinarith [Nat.mul_le_mul_left (2^w.bits) (show 1 ≤ s by omega)]
  subst t s
  simpa using hd

theorem regular {w : Word} {x y : ℕ} (hx : w.realize x y) (hs : w.stays) :
    2^w.bits * y ≤ 3^w.trits * (x + w.bits) := by
  induction w generalizing y with
  | nil => simp [realize] at hx; simp [bits,trits,hx]
  | u w ih =>
    obtain ⟨b,hb,rfl⟩ := hx
    have hi := ih hb hs.1
    rw [bits,trits,pow_add,pow_add]
    norm_num
    nlinarith [Nat.zero_le (3^w.trits)]
  | v w ih =>
    obtain ⟨b,hb,rfl⟩ := hx
    have hi := ih hb hs.1
    have hg := hs.2
    rw [bits,trits,pow_add,pow_add]
    norm_num
    nlinarith [Nat.zero_le (3^w.trits)]

theorem drop {w : Word} {x y : ℕ} (hx : w.realize x y) (hs : w.stays)
    (hl : 3^w.trits < 2^w.bits) (hgap : w.bits * 2^w.bits < (2^w.bits-3^w.trits)*x) :
    y < x := by
  have h := regular hx hs
  have he : 2^w.bits - 3^w.trits + 3^w.trits = 2^w.bits := Nat.sub_add_cancel hl.le
  apply Nat.lt_of_mul_lt_mul_left (a:=2^w.bits)
  nlinarith [congrArg (· * x) he]

#print axioms code
#print axioms small_unique
#print axioms drop

end Word
end OrdinaryDescent.TwoBranch
