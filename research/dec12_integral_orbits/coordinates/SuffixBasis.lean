import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
A bounded additive basis at the end of a Syracuse word.
`w` lists pairs (binary multiplier, departing odd state), earliest first.
A multiplier 4 must be followed by a multiplier 2 unless it is last.
No asymptotic or distributional assumption occurs.
-/

namespace SuffixBasis

abbrev Word := List (ℤ × ℤ)

def first : Word → ℤ → ℤ
  | [], u => u
  | (_,x) :: _, _ => x

def light : Word → Prop
  | [] => True
  | (b,_) :: _ => b = 2

def Path : Word → ℤ → Prop
  | [], _ => True
  | (b,x) :: w, u =>
    (b = 2 ∨ (b = 4 ∧ light w)) ∧ 3*x+1 = b*first w u ∧ Path w u

/-- A sum over the departing states using digits from -3 to 3. -/
def Sum : Word → ℤ → Prop
  | [], s => s = 0
  | (_,x) :: w, s => ∃ d y : ℤ, -3 ≤ d ∧ d ≤ 3 ∧ Sum w y ∧ s = d*x+y

def mass (w : Word) : ℤ := 3^w.length

def carry : Word → ℤ
  | [] => 0
  | (b,_) :: w => b * carry w + mass w

/-- Radius of the interval in the numerator lattice. -/
def radius : Word → ℤ
  | [] => 0
  | (b,x) :: w => 3 * radius w + carry ((b,x) :: w) + if w = [] then 2 else 0

theorem mass_cons (b x : ℤ) (w : Word) :
    mass ((b,x) :: w) = 3 * mass w := by
  simp [mass,pow_succ,mul_comm]

theorem mass_pos (w : Word) : 0 < mass w := by
  unfold mass
  exact pow_pos (by decide) _

theorem affine {w : Word} {u : ℤ} (h : Path w u) :
    u ∣ mass w * first w u + carry w := by
  induction w with
  | nil => simp [mass,first,carry]
  | cons bx w ih =>
    obtain ⟨b,x⟩ := bx
    obtain ⟨_,e,p⟩ := h
    rw [mass_cons,first,carry]
    convert dvd_mul_of_dvd_right (ih p) b using 1
    nlinarith only [congrArg (fun a => mass w * a) e]

theorem prime {w : Word} {u : ℤ} (h : Path w u) (ne : w ≠ []) :
    carry w % 3 ≠ 0 := by
  induction w with
  | nil => contradiction
  | cons bx w ih =>
    obtain ⟨b,x⟩ := bx
    obtain ⟨hb,_,p⟩ := h
    by_cases hn : w = []
    · subst w
      simp [carry,mass]
    · have h₁ := ih p hn
      have h₂ : mass w % 3 = 0 := by
        obtain _ | ⟨⟨c,z⟩,v⟩ := w
        · contradiction
        rw [mass_cons]
        omega
      rw [carry]
      rcases hb with rfl | ⟨rfl,_⟩ <;> omega

/-- Every transition leaves enough room to fill the three congruence classes. -/
theorem bounds {w : Word} {u : ℤ} (h : Path w u) :
    0 ≤ carry w ∧
    mass w + 2*carry w ≤ 2*radius w + 1 ∧
    (light w → mass w + 4*carry w ≤ 2*radius w + 1) ∧
    (w ≠ [] → mass w ≤ radius w ∧ 5*mass w+4*carry w ≤ 6*radius w+1) := by
  induction w with
  | nil => simp [carry,mass,radius]
  | cons bx w ih =>
    obtain ⟨b,x⟩ := bx
    obtain ⟨hb,_,p⟩ := h
    by_cases hn : w = []
    · subst w
      simp [carry,mass,radius,light]
    obtain ⟨hc,hw,hl,hr⟩ := ih p
    obtain ⟨hr₁,hr₂⟩ := hr hn
    have hm := mass_pos w
    simp only [mass_cons,radius,carry,ite_eq_right hn,light]
    rcases hb with rfl | ⟨rfl,hf⟩
    · omega
    · have := hl hf
      omega

private theorem split_nonneg {r c t : ℤ} (hc : 0 ≤ c) (h : c ≤ 2*r+1)
    (hn : c % 3 ≠ 0) (ht : 0 ≤ t) (hb : t ≤ 3*r+c) :
    ∃ d y : ℤ, -3 ≤ d ∧ d ≤ 3 ∧ -r ≤ y ∧ y ≤ r ∧ t = d*c+3*y := by
  have ha : ∃ d : ℤ, 1 ≤ d ∧ d ≤ 3 ∧ (t-d*c)%3 = 0 := by
    by_cases e : (t-c)%3 = 0
    · exact ⟨1,by decide,by decide,by simpa using e⟩
    by_cases f : (t-2*c)%3 = 0
    · exact ⟨2,by decide,by decide,f⟩
    have hd : c%3 = 1 ∨ c%3 = 2 := by omega
    have ht₁ : t%3 = 0 ∨ t%3 = 1 ∨ t%3 = 2 := by omega
    refine ⟨3,by decide,by decide,?_⟩
    rcases hd with h' | h' <;> rcases ht₁ with h'' | h'' | h'' <;> omega
  obtain ⟨d,hd,hd',he⟩ := ha
  let a := (t-d*c)/3
  have h₁ : c ≤ d*c := by nlinarith only [hc,hd]
  have h₂ : d*c ≤ 3*c := by nlinarith only [hc,hd']
  have h₃ : t=d*c+3*a := by unfold a;omega
  by_cases hy : -r ≤ a
  · exact ⟨d,a,by omega,hd',hy,by omega,h₃⟩
  refine ⟨d-3,a+c,by omega,by omega,by omega,by omega,?_⟩
  linarith only [h₃]

theorem split {r c t : ℤ} (hc : 0 ≤ c) (h : c ≤ 2*r+1)
    (hn : c % 3 ≠ 0) (ht : -(3*r+c) ≤ t) (hb : t ≤ 3*r+c) :
    ∃ d y : ℤ, -3 ≤ d ∧ d ≤ 3 ∧ -r ≤ y ∧ y ≤ r ∧ t = d*c+3*y := by
  by_cases hp : 0 ≤ t
  · exact split_nonneg hc h hn hp hb
  obtain ⟨d,y,hd,hd',hy,hy',he⟩ :=
    split_nonneg hc h hn (show 0 ≤ -t by omega) (by omega)
  refine ⟨-d,-y,by omega,by omega,by omega,by omega,?_⟩
  linarith only [he]

theorem interval {w : Word} {u t : ℤ} (h : Path w u)
    (ht : -radius w ≤ t) (ht' : t ≤ radius w) :
    ∃ s, Sum w s ∧ u ∣ mass w * s + t := by
  induction w generalizing t with
  | nil =>
    have : t = 0 := by simp only [radius] at ht ht'; omega
    exact ⟨0,rfl,by simp [this]⟩
  | cons bx w ih =>
    obtain ⟨b,x⟩ := bx
    have hf : u ∣ mass ((b,x) :: w) * x + carry ((b,x) :: w) := affine h
    have hc := (bounds h).1
    have hp := prime h (by simp)
    obtain ⟨hb,_,p⟩ := h
    by_cases hn : w = []
    · subst w
      simp [radius,carry,mass] at ht ht'
      have hs : Sum [(b,x)] (t*x) := ⟨t,0,ht,ht',rfl,by ring⟩
      refine ⟨t*x,hs,?_⟩
      convert dvd_mul_of_dvd_right hf t using 1
      simp [mass,carry]
      ring
    have hstep : carry ((b,x) :: w) ≤ 2*radius w+1 := by
      obtain ⟨_,h₁,h₂,_⟩ := bounds p
      rw [carry]
      rcases hb with rfl | ⟨rfl,hl⟩
      · omega
      · have := h₂ hl
        omega
    simp only [radius,ite_eq_right hn,add_zero] at ht ht'
    obtain ⟨d,y,hd,hd',hy,hy',he⟩ := split hc hstep hp ht ht'
    obtain ⟨s,hs,hs'⟩ := ih p hy hy'
    refine ⟨d*x+s,⟨d,s,hd,hd',hs,rfl⟩,?_⟩
    convert Int.dvd_add (dvd_mul_of_dvd_right hf d) (dvd_mul_of_dvd_right hs' 3) using 1
    rw [mass_cons,he]
    ring

private theorem unit {w : Word} {u : ℤ} (h : Path w u) (ne : w ≠ []) :
    ∃ v : ℤ, u ∣ 3*v+1 := by
  induction w with
  | nil => contradiction
  | cons bx w ih =>
    obtain ⟨b,x⟩ := bx
    obtain ⟨_,e,p⟩ := h
    by_cases hn : w = []
    · subst w
      exact ⟨x,by rw [e,first,mul_comm]; exact ⟨b,rfl⟩⟩
    exact ih p hn

private theorem cancel {w : Word} {u a : ℤ} (h : Path w u)
    (ha : u ∣ mass w * a) : u ∣ a := by
  induction w generalizing a with
  | nil => simpa [mass] using ha
  | cons bx w ih =>
    obtain ⟨b,x⟩ := bx
    obtain ⟨v,hv⟩ := unit h (by simp)
    obtain ⟨_,_,p⟩ := h
    rw [mass_cons] at ha
    have h₁ : u ∣ 3*a := ih p (by convert ha using 1; ring)
    convert Int.dvd_sub (dvd_mul_of_dvd_right hv a) (dvd_mul_of_dvd_right h₁ v) using 1
    ring

/-- Exact coverage modulo the terminal integer. -/
theorem coverage {w : Word} {u : ℤ} (h : Path w u)
    (hu : 0 < u) (hr : u ≤ 2*radius w+1) (a : ℤ) :
    ∃ s, Sum w s ∧ u ∣ s - a := by
  let v := radius w - mass w * a
  let t := v%u - radius w
  have hx := Int.emod_nonneg v (by omega : u ≠ 0)
  have hy := Int.emod_lt_of_pos v hu
  obtain ⟨s,hs,ht⟩ := interval (t := t) h (by unfold t;omega) (by unfold t;omega)
  refine ⟨s,hs,cancel h ?_⟩
  have hv : u ∣ t + mass w * a := by
    have : t + mass w * a = -(v/u)*u := by
      unfold t
      have := Int.emod_add_mul_ediv v u
      change v%u + u * (v/u) = v at this
      rw [neg_mul,mul_comm (v/u) u]
      have hv : radius w - mass w * a = v := rfl
      omega
    rw [this,mul_comm]
    exact ⟨_,rfl⟩
  convert Int.dvd_sub ht hv using 1
  ring

theorem short {w : Word} {u : ℤ} (h : Path w u)
    (hu : 0 < u) (hr : u ≤ 3^w.length) (a : ℤ) :
    ∃ s, Sum w s ∧ u ∣ s - a := by
  apply coverage h hu _ a
  by_cases hn : w = []
  · subst w
    simpa [radius] using hr
  have := ((bounds h).2.2.2 hn).1
  change u ≤ mass w at hr
  omega


/-- The integral numerator of the sum of all the affine corrections. -/
def span : Word → ℤ
  | [] => 0
  | (b,x) :: w => 3 * span w + carry ((b,x) :: w)

def total : Word → ℤ
  | [] => 0
  | (_,x) :: w => x + total w

def Bounded (D : ℤ) : Word → ℤ → Prop
  | [], s => s = 0
  | (_,x) :: w, s => ∃ d y : ℤ, -D ≤ d ∧ d ≤ D ∧ Bounded D w y ∧ s = d*x+y

def Full (w : Word) (u D : ℤ) : Prop :=
  ∀ a : ℤ, ∃ s, Bounded D w s ∧ u ∣ s-a

theorem span_bounds {w : Word} {u : ℤ} (h : Path w u) :
    0 ≤ span w ∧ span w ≤ radius w ∧
    mass w * (w.length : ℤ) ≤ 3 * span w ∧
    span w ≤ 7 * mass w * (w.length : ℤ) ∧
    carry w ≤ 7 * mass w ∧ (light w → carry w ≤ 5 * mass w) := by
  induction w with
  | nil => simp [span,radius,carry,mass]
  | cons bx w ih =>
    obtain ⟨b,x⟩ := bx
    obtain ⟨hb,_,p⟩ := h
    obtain ⟨hs,hr,hl,hh,hc,hf⟩ := ih p
    have hm := mass_pos w
    have hn := (bounds p).1
    simp only [span,radius,carry,mass_cons,List.length_cons,Nat.cast_add,Nat.cast_one,light]
    have he : 0 ≤ (if w = [] then (2 : ℤ) else 0) := by split <;> decide
    have h₁ : 3 * mass w * ((w.length : ℤ)+1) ≤ 9 * span w + 3 * mass w :=
      by linarith only [hl]
    have h₂ : 3 * span w ≤ 7 * (3 * mass w) * ((w.length : ℤ)+1) - 21 * mass w :=
      by linarith only [hh]
    rcases hb with rfl | ⟨rfl,h₂'⟩
    · omega
    · have := hf h₂'
      omega

theorem total_affine {w : Word} {u : ℤ} (h : Path w u) :
    u ∣ mass w * total w + span w := by
  induction w with
  | nil => simp [total,span]
  | cons bx w ih =>
    obtain ⟨b,x⟩ := bx
    have hf : u ∣ mass ((b,x) :: w) * x + carry ((b,x) :: w) := affine h
    obtain ⟨_,_,p⟩ := h
    convert Int.dvd_add hf (dvd_mul_of_dvd_right (ih p) 3) using 1
    rw [mass_cons,span,total]
    ring

private theorem upgrade {w : Word} {s e : ℤ} (h : Sum w s) (k : ℕ)
    (he : -(k : ℤ) ≤ e) (he' : e ≤ (k : ℤ)) :
    Bounded (3 + k) w (s + e * total w) := by
  induction w generalizing s with
  | nil => simp [Bounded,total,show s = 0 from h]
  | cons bx w ih =>
    obtain ⟨b,x⟩ := bx
    obtain ⟨d,y,hd,hd',hy,rfl⟩ := h
    refine ⟨d+e,y+e*total w,by omega,by omega,ih hy,?_⟩
    rw [total]
    ring

private theorem center {S R t : ℤ} (hp : 0 ≤ S) (hs : S ≤ R) (k : ℕ)
    (ht : -(R+k*S) ≤ t) (ht' : t ≤ R+k*S) :
    ∃ e : ℤ, -(k : ℤ) ≤ e ∧ e ≤ (k : ℤ) ∧ -R ≤ t-e*S ∧ t-e*S ≤ R := by
  induction k generalizing t with
  | zero =>
    simp only [Nat.cast_zero,zero_mul,add_zero] at ht ht'
    exact ⟨0,by simp,by simp,by simpa using ht,by simpa using ht'⟩
  | succ k ih =>
    simp only [Nat.cast_succ,add_mul,one_mul] at ht ht'
    have hk := mul_nonneg (Int.natCast_nonneg k) hp
    by_cases hn : 0 ≤ t
    · obtain ⟨e,h₁,h₂,h₃,h₄⟩ := ih (t := t-S) (by omega) (by omega)
      refine ⟨e+1,by omega,by omega,?_⟩
      rw [add_mul,one_mul]
      omega
    obtain ⟨e,h₁,h₂,h₃,h₄⟩ := ih (t := t+S) (by omega) (by omega)
    refine ⟨e-1,by omega,by omega,?_⟩
    rw [sub_mul,one_mul]
    omega

theorem sufficient {w : Word} {u : ℤ} (h : Path w u)
    (hu : 0 < u) (k : ℕ) (hr : u ≤ 2*(radius w+k*span w)+1) :
    Full w u (3+k) := by
  intro a
  let R := radius w+k*span w
  let v := R - mass w*a
  let t := v%u - R
  change u ≤ 2*R+1 at hr
  have hx := Int.emod_nonneg v (by omega : u ≠ 0)
  have hy := Int.emod_lt_of_pos v hu
  have h₁ : -R ≤ t := by unfold t;omega
  have h₂ : t ≤ R := by unfold t;omega
  obtain ⟨hs,hp,_⟩ := span_bounds h
  obtain ⟨e,he,he',ht,ht'⟩ := center hs hp k h₁ h₂
  obtain ⟨s,hb,hd⟩ := interval h ht ht'
  refine ⟨s+e*total w,upgrade hb k he he',cancel h ?_⟩
  have hv : u ∣ t + mass w * a := by
    have : t + mass w * a = -(v/u)*u := by
      unfold t
      have := Int.emod_add_mul_ediv v u
      rw [neg_mul,mul_comm (v/u) u]
      have hv : R - mass w * a = v := rfl
      omega
    rw [this,mul_comm]
    exact ⟨_,rfl⟩
  convert Int.dvd_sub (Int.dvd_add hd (dvd_mul_of_dvd_right (total_affine h) e)) hv using 1
  ring

theorem bounded_affine {w : Word} {u s D : ℤ} (h : Path w u)
    (b : Bounded D w s) :
    ∃ t, -(D * span w) ≤ t ∧ t ≤ D * span w ∧ u ∣ mass w * s + t := by
  induction w generalizing s with
  | nil => exact ⟨0,by simp [span],by simp [span],by simp [show s = 0 from b]⟩
  | cons bx w ih =>
    obtain ⟨a,x⟩ := bx
    have hf : u ∣ mass ((a,x) :: w) * x + carry ((a,x) :: w) := affine h
    have hc := (bounds h).1
    obtain ⟨_,_,p⟩ := h
    obtain ⟨d,y,hd,hd',hb,rfl⟩ := b
    obtain ⟨t,ht,ht',he⟩ := ih p hb
    have h₁ := mul_le_mul_of_nonneg_right hd hc
    have h₂ := mul_le_mul_of_nonneg_right hd' hc
    refine ⟨d * carry ((a,x) :: w) + 3*t,?_,?_,?_⟩
    · rw [span]; linarith only [h₁,ht]
    · rw [span]; linarith only [h₂,ht']
    convert Int.dvd_add (dvd_mul_of_dvd_right hf d) (dvd_mul_of_dvd_right he 3) using 1
    rw [mass_cons]
    ring

private theorem inverse {w : Word} {u : ℤ} (h : Path w u) :
    ∃ b, u ∣ mass w * b - 1 := by
  induction w with
  | nil => exact ⟨1,by simp [mass]⟩
  | cons bx w ih =>
    obtain ⟨a,x⟩ := bx
    obtain ⟨v,hv⟩ := unit h (by simp)
    obtain ⟨_,_,p⟩ := h
    obtain ⟨b,hb⟩ := ih p
    refine ⟨-v*b,?_⟩
    convert Int.dvd_sub hb (dvd_mul_of_dvd_right hv (mass w*b)) using 1
    rw [mass_cons]
    ring

theorem necessary {w : Word} {u D : ℤ} (h : Path w u)
    (hf : Full w u D) : u ≤ 2*D*span w+1 := by
  obtain ⟨b,hb⟩ := inverse h
  let v := D*span w+1
  obtain ⟨s,hs,ha⟩ := hf (b*v)
  obtain ⟨t,ht,ht',he⟩ := bounded_affine h hs
  have hv : u ∣ v+t := by
    convert Int.dvd_sub (Int.dvd_sub he (dvd_mul_of_dvd_right ha (mass w)))
      (dvd_mul_of_dvd_right hb v) using 1
    ring
  have hp : 0 < v+t := by unfold v;omega
  have := Int.le_of_dvd hp hv
  unfold v at this
  linarith only [ht',this]

end SuffixBasis

#print axioms SuffixBasis.interval
#print axioms SuffixBasis.coverage
#print axioms SuffixBasis.short
#print axioms SuffixBasis.span_bounds
#print axioms SuffixBasis.sufficient
#print axioms SuffixBasis.necessary
