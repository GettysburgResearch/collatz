import Std

/-!
Exact decoding for a sparse record of rounded high parts.
A record (s,q,c,d) imposes 2^s V' + c = 3^q V + d.
Identical records on two paths force the initial high parts to agree
to the full binary precision of the clock. See BAND_CODE.md.
-/

namespace BandCode

structure Block where
  s : Nat
  q : Nat
  c : Nat
  d : Nat

def Span : List Block → Nat
  | [] => 0
  | b :: bs => b.s + Span bs

def Fits : List Block → Nat → Prop
  | [], _ => True
  | b :: bs, u => ∃ v, 2^b.s * v + b.c = 3^b.q * u + b.d ∧ Fits bs v

theorem distance (bs : List Block) {u w : Nat}
    (hu : Fits bs u) (hw : Fits bs w) : 2^(Span bs) ∣ u - w := by
  induction bs generalizing u w with
  | nil => simp [Span]
  | cons b bs ih =>
    obtain ⟨v,hv,hfit⟩ := hu
    obtain ⟨z,hz,hfit'⟩ := hw
    have hh := ih hfit hfit'
    have eq : 3^b.q * (u-w) = 2^b.s * (v-z) := by
      rw [Nat.mul_sub, Nat.mul_sub]
      omega
    have hc := ((show Nat.Coprime 2 3 by decide).pow_left (Span (b::bs))).pow_right b.q
    apply hc.dvd_of_dvd_mul_left
    rw [eq,Span,Nat.pow_add]
    exact Nat.mul_dvd_mul_left _ hh

theorem close_unique (bs : List Block) {u w : Nat}
    (hu : Fits bs u) (hw : Fits bs w)
    (bu : u-w < 2^(Span bs)) (bw : w-u < 2^(Span bs)) : u = w := by
  have h := distance bs hu hw
  have h' := distance bs hw hu
  rcases Nat.lt_trichotomy u w with hlt | heq | hgt
  · have := Nat.le_of_dvd (show 0 < w-u by omega) h'
    omega
  · exact heq
  · have := Nat.le_of_dvd (show 0 < u-w by omega) h
    omega

theorem decode (bs : List Block) {x y u w D M r : Nat}
    (hD : 0 < D) (hx : D*x + M/2 = M*u + r) (hy : D*y + M/2 = M*w + r)
    (hu : Fits bs u) (hw : Fits bs w)
    (bu : u-w < 2^(Span bs)) (bw : w-u < 2^(Span bs)) : x = y := by
  have := close_unique bs hu hw bu bw
  subst w
  exact Nat.eq_of_mul_eq_mul_left hD (by omega)

theorem exact_step {x y u v D M R a d : Nat}
    (h : 2*y = a*x + d) (ha : a ≤ 3) (hd : d ≤ 1)
    (hx : D*x ≤ M*u+R ∧ M*u ≤ D*x+R)
    (hy : D*y ≤ M*v+R ∧ M*v ≤ D*y+R)
    (gap : D+5*R < M) : 2*v = a*u := by
  have h' := congrArg (fun n => D*n) h
  change D*(2*y) = D*(a*x+d) at h'
  rw [Nat.mul_add,Nat.mul_left_comm D 2,Nat.mul_left_comm D a] at h'
  have h₁ := Nat.mul_le_mul_left a hx.1
  have h₂ := Nat.mul_le_mul_left a hx.2
  rw [Nat.mul_add] at h₁ h₂
  have he := Nat.mul_le_mul_left D hd
  have hf := Nat.mul_le_mul_right R ha
  rw [Nat.mul_one] at he
  have ub : M*(2*v) < M*(a*u+1) := by
    rw [Nat.mul_add,Nat.mul_one,Nat.mul_left_comm M 2,Nat.mul_left_comm M a]
    omega
  have lb : M*(a*u) < M*(2*v+1) := by
    rw [Nat.mul_add,Nat.mul_one,Nat.mul_left_comm M a,Nat.mul_left_comm M 2]
    omega
  have := Nat.lt_of_mul_lt_mul_left ub
  have := Nat.lt_of_mul_lt_mul_left lb
  omega

#print axioms distance
#print axioms close_unique
#print axioms decode
#print axioms exact_step

end BandCode
