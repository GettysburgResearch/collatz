import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity

/-!
First descent of one lifted integer detects a bounded visit to 1.
The argument uses explicit natural-number inequalities, with no
distribution assumption. See oracle/SIGNAL.md for the construction.
-/

namespace CollatzSignal

def T (x : ℕ) : ℕ := if x % 2 = 0 then x / 2 else (3*x+1) / 2

def f (x : ℕ) : ℕ → ℕ
  | 0 => x
  | i+1 => T (f x i)

def Hit (x t : ℕ) : Prop := ∃ i ≤ t, f x i = 1
def Drop (x t : ℕ) : Prop := ∃ i ≤ t, f x i < x

lemma shift (x i j : ℕ) : f x (i+j) = f (f x i) j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [← Nat.add_assoc, f, f, ih]

lemma positive {x : ℕ} (hx : 0 < x) (i : ℕ) : 0 < f x i := by
  induction i with
  | zero => exact hx
  | succ i ih => rw [f]; unfold T; split <;> omega

lemma above_half (x i : ℕ) : x ≤ 2^i * f x i := by
  induction i with
  | zero => simp [f]
  | succ i ih =>
    rw [pow_succ, mul_assoc, f]
    apply le_trans ih
    apply Nat.mul_le_mul_left
    unfold T
    split <;> omega

lemma congrSteps (x J t i : ℕ) (hi : i ≤ t) :
    ∃ D, f (x + 2^t*J) i = f x i + 2^(t-i)*D := by
  induction i with
  | zero => exact ⟨J, by simp [f]⟩
  | succ i ih =>
    obtain ⟨d, hd⟩ := ih (by omega)
    rw [f, hd, f, show t-i = t-(i+1)+1 by omega, pow_succ]
    set y := f x i
    set p := 2^(t-(i+1))
    by_cases hy : y % 2 = 0
    · refine ⟨d, ?_⟩
      have : (y+p*2*d) % 2 = 0 := by rw [show p*2*d=2*(p*d) by ring]; omega
      simp only [T, if_pos hy, if_pos this]
      rw [show p*2*d=2*(p*d) by ring]; omega
    · refine ⟨3*d, ?_⟩
      have : (y+p*2*d) % 2 ≠ 0 := by rw [show p*2*d=2*(p*d) by ring]; omega
      simp only [T, if_neg hy, if_neg this]
      rw [show 3*(y+p*2*d)+1=3*y+1+2*(p*(3*d)) by ring]; omega

lemma local_ratios (x z : ℕ) (hz : x ≤ z) (hp : z%2 = x%2) :
    T z * x ≤ z * T x ∧ (32 ≤ x → 96 * z * T x ≤ 97 * T z * x) := by
  have ex : 2*T x = if x%2=0 then x else 3*x+1 := by unfold T; split <;> omega
  have ez : 2*T z = if x%2=0 then z else 3*z+1 := by unfold T; rw [hp]; split <;> omega
  split at ex <;> rename_i h
  · rw [if_pos h] at ez
    constructor
    · nlinarith [congrArg (fun a => a*x) ez, congrArg (fun a => z*a) ex]
    · intro; nlinarith [congrArg (fun a => a*x) ez, congrArg (fun a => z*a) ex]
  · rw [if_neg h] at ez
    constructor
    · nlinarith [congrArg (fun a => a*x) ez, congrArg (fun a => z*a) ex]
    · intro hx
      nlinarith [congrArg (fun a => a*x) ez, congrArg (fun a => z*a) ex,
        Nat.mul_le_mul_right z hx]

lemma ratios (x J t i : ℕ) (hx : 0 < x) (hi : i ≤ t) :
    let z := x+2^t*J
    f z i * x ≤ z * f x i ∧
    ((∀ j < i, 32 ≤ f x j) → 96^i * z * f x i ≤ 97^i * f z i * x) := by
  dsimp
  induction i with
  | zero => simp [f]
  | succ i ih =>
    obtain ⟨d, hd⟩ := congrSteps x J t i (by omega)
    rw [show t-i = t-(i+1)+1 by omega, pow_succ, mul_assoc, mul_comm 2] at hd
    set z := x+2^t*J
    have le : f x i ≤ f z i := by rw [hd]; omega
    have eq : f z i % 2 = f x i % 2 := by rw [hd, ← mul_assoc]; omega
    obtain ⟨u,v⟩ := local_ratios _ _ le eq
    obtain ⟨p,q⟩ := ih (by omega)
    rw [f, f]
    constructor
    · apply Nat.le_of_mul_le_mul_left _ (positive hx i)
      calc
        _ = (T (f z i) * f x i) * x := by ring
        _ ≤ (f z i * T (f x i)) * x := Nat.mul_le_mul_right _ u
        _ = (f z i * x) * T (f x i) := by ring
        _ ≤ (z * f x i) * T (f x i) := Nat.mul_le_mul_right _ p
        _ = _ := by ring
    · intro h
      specialize q (fun j hj => h j (by omega))
      specialize v (h i (by omega))
      apply Nat.le_of_mul_le_mul_left _ (positive hx i)
      rw [pow_succ, pow_succ]
      calc
        _ = (96^i * z * f x i) * (96 * T (f x i)) := by ring
        _ ≤ (97^i * f z i * x) * (96 * T (f x i)) := Nat.mul_le_mul_right _ q
        _ = (97^i*x) * (96 * f z i * T (f x i)) := by ring
        _ ≤ (97^i*x) * (97*T (f z i)*f x i) := Nat.mul_le_mul_left _ v
        _ = _ := by ring

lemma small (x : ℕ) (hx : 0 < x) (hx' : x < 32) : Hit x 100 := by
  have hall : ∀ i : Fin 32, f (i.val+1) 100 = 1 ∨ f (i.val+1) 99 = 1 := by
    decide +kernel
  have hp := hall ⟨x-1, by omega⟩
  simp only [Nat.sub_add_cancel hx] at hp
  exact hp.elim (fun h => ⟨100, by decide, h⟩) (fun h => ⟨99, by decide, h⟩)

lemma avoids {x t : ℕ} (hx : 0 < x) (h : ¬ Hit x (t+100)) (j : ℕ) (hj : j ≤ t) :
    32 ≤ f x j := by
  by_contra! hb
  obtain ⟨k,hk,he⟩ := small _ (positive hx j) hb
  exact h ⟨j+k, by omega, by rw [shift, he]⟩

lemma ones (x v r i : ℕ) (h : x+1=2^r*v) (hi : i ≤ r) :
    f x i + 1 = 3^i * (2^(r-i)*v) := by
  induction i with
  | zero => simpa [f] using h
  | succ i ih =>
    specialize ih (by omega)
    rw [show r-i = r-(i+1)+1 by omega, pow_succ] at ih
    set p := 2^(r-(i+1))
    rw [show 3^i*(p*2*v)=2*(3^i*(p*v)) by ring] at ih
    rw [f, pow_succ, show 3^i*3*(p*v)=3*(3^i*(p*v)) by ring]
    unfold T
    split <;> omega

lemma ascent (x v r i : ℕ) (h : x+1=2^r*v) (hi : i ≤ r) :
    x ≤ f x i := by
  have he := ones x v r i h hi
  suffices x+1 ≤ f x i + 1 by omega
  rw [he,h]
  calc
    _ = 2^i * (2^(r-i)*v) := by rw [← mul_assoc, ← pow_add, Nat.add_sub_of_le hi]
    _ ≤ _ := by gcongr; norm_num

lemma two (j d : ℕ) : f (1+4^j*d) (2*j) = 1+3^j*d := by
  induction j generalizing d with
  | zero => simp [f]
  | succ j ih =>
    rw [Nat.mul_succ, Nat.add_comm (2*j), shift, pow_succ]
    have aux (z : ℕ) : f (1+4*z) 2 = 1+3*z := by
      simp only [f, T]
      split_ifs <;> omega
    rw [show 4^j*4*d=4*(4^j*d) by ring, aux, show 3*(4^j*d)=4^j*(3*d) by ring,
        ih, pow_succ, mul_assoc]

lemma power_guard (m b : ℕ) (hb : 8*b ≤ m) :
    2^b * 2^(4*m) * 4^m * 97^(12*m) ≤ 3^(4*m) * 96^(12*m) := by
  have h : 2^b * 10^m ≤ 11^m := by
    obtain ⟨s,rfl⟩ := Nat.exists_eq_add_of_le hb
    rw [pow_add, pow_add, pow_mul, pow_mul, ← mul_assoc, ← mul_pow]
    gcongr <;> norm_num
  rw [pow_mul, pow_mul, pow_mul, pow_mul, mul_assoc, ← mul_pow,
      mul_assoc, ← mul_pow, ← mul_pow]
  apply Nat.le_of_mul_le_mul_left _ (show 0 < 10^m by positivity)
  calc
    _ = (2^b*10^m) * (2^4*4*97^12)^m := by ring
    _ ≤ 11^m * (2^4*4*97^12)^m := Nat.mul_le_mul_right _ h
    _ ≤ _ := by rw [← mul_pow, ← mul_pow]; exact Nat.pow_le_pow_left (by norm_num) m

lemma weaken (c d i t : ℕ) (hi : i ≤ t) (h : 96^i*c ≤ 97^i*d) :
    96^t*c ≤ 97^t*d := by
  obtain ⟨s,rfl⟩ := Nat.exists_eq_add_of_le hi
  rw [pow_add, pow_add, mul_right_comm, mul_right_comm _ _ d]
  exact Nat.mul_le_mul h (Nat.pow_le_pow_left (by decide) _)

lemma guarded (X x J m b i : ℕ) (hb : 8*b ≤ m)
    (hlo : 0 < x) (hhi : x ≤ 2*4^m)
    (hz : 3^(4*m)*X ≤ 2^(4*m)*(x+2^(12*m)*J))
    (hn : ¬ Hit x (12*m+100)) (hi : i ≤ 12*m) :
    2^(b+1)*X ≤ f (x+2^(12*m)*J) i := by
  set z := x+2^(12*m)*J
  have h := (ratios x J (12*m) i hlo hi).2 (fun j hj => avoids hlo hn j (by omega))
  have u := avoids hlo hn i hi
  rw [mul_assoc, mul_assoc (97^i)] at h
  have v := weaken _ _ _ _ hi h
  apply Nat.le_of_mul_le_mul_left _ (show 0 < 2^(4*m)*97^(12*m)*x by positivity)
  calc
    _ ≤ 2^(4*m)*97^(12*m)*(2*4^m) * (2^(b+1)*X) := by gcongr
    _ = (2^b*2^(4*m)*4^m*97^(12*m)) * X * 4 := by rw [pow_succ]; ring
    _ ≤ (3^(4*m)*96^(12*m)) * X * f x i := by
      exact Nat.mul_le_mul (Nat.mul_le_mul_right X (power_guard _ _ hb)) (by omega)
    _ = 96^(12*m)*(3^(4*m)*X)*f x i := by ring
    _ ≤ 96^(12*m)*(2^(4*m)*z)*f x i := by gcongr
    _ = 2^(4*m)*(96^(12*m)*(z*f x i)) := by ring
    _ ≤ 2^(4*m)*(97^(12*m)*(f z i*x)) := Nat.mul_le_mul_left _ v
    _ = _ := by ring

lemma hit_forces_drop (x X J m j i : ℕ) (hx : 0 < x) (hX : 3 ≤ X)
    (hi : i+2*j ≤ 12*m) (hit : f x i = 1)
    (hc : 4 * 3^(4*m) * 3^j ≤ x * 2^(4*m) * 4^j)
    (hu : 2^(4*m)*(x+2^(12*m)*J) ≤ 2*3^(4*m)*X) :
    f (x+2^(12*m)*J) (i+2*j) < X := by
  obtain ⟨d, hd⟩ := congrSteps x J (12*m) i (by omega)
  have u := (ratios x J (12*m) i hx (by omega)).1
  rw [hit,mul_one] at u
  rw [hit, show 12*m-i=2*j+(12*m-i-2*j) by omega, pow_add, pow_mul 2 2 j, mul_assoc] at hd
  set w := 2^(12*m-i-2*j)*d
  change f (x+2^(12*m)*J) i = 1+4^j*w at hd
  rw [shift, hd, two]
  rw [hd] at u
  have hwu : 2*(3^j*w) ≤ X := by
    apply Nat.le_of_mul_le_mul_left _ (show 0 < 2*3^(4*m) by positivity)
    calc
      _ = (4*3^(4*m)*3^j)*w := by ring
      _ ≤ (x*2^(4*m)*4^j)*w := Nat.mul_le_mul_right _ hc
      _ = 2^(4*m)*(4^j*w*x) := by ring
      _ ≤ 2^(4*m)*((1+4^j*w)*x) := by gcongr; omega
      _ ≤ 2^(4*m)*(x+2^(12*m)*J) := Nat.mul_le_mul_left _ u
      _ ≤ _ := hu
  omega

lemma gain (x m : ℕ) (hm : 32 ≤ m) (hx : 4^m ≤ x) :
    4 * 3^(4*m) * 3^m ≤ x * 2^(4*m) * 4^m := by
  calc
    _ = 4 * 243^m := by rw [pow_mul, mul_assoc, ← mul_pow]; rfl
    _ ≤ 256^m := by
      obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hm
      rw [pow_add, pow_add, ← mul_assoc]
      exact Nat.mul_le_mul (by norm_num) (Nat.pow_le_pow_left (by decide) _)
    _ = 4^m * 2^(4*m) * 4^m := by rw [pow_mul, ← mul_pow, ← mul_pow]; rfl
    _ ≤ _ := by gcongr

/-- The two comparisons are the elementary size bounds after the initial odd run. -/
structure Code (x X m b : ℕ) : Prop where
  size : 2^(16*m+b) ≤ X ∧ X < 2^(16*m+b+1)
  start : ∃ v, X+1=2^(4*m)*v
  copies : ∃ J, f X (4*m) = x+2^(12*m)*J

lemma compare (x X m b J : ℕ) (hc : Code x X m b)
    (h : f X (4*m) = x+2^(12*m)*J) (hX : 0 < X) :
    3^(4*m)*X ≤ 2^(4*m)*(x+2^(12*m)*J) ∧
    2^(4*m)*(x+2^(12*m)*J) ≤ 2*3^(4*m)*X := by
  obtain ⟨v,hv⟩ := hc.start
  have a := ones X v (4*m) (4*m) hv (le_refl _)
  simp only [h, Nat.sub_self, pow_zero, one_mul] at a
  have p : 2^(4*m) * ((x+2^(12*m)*J)+1) = 3^(4*m)*(X+1) := by
    rw [a,hv]; ring
  rw [mul_add _ (x+2^(12*m)*J), mul_one, mul_add (3^(4*m)), mul_one] at p
  have pp : (2:ℕ)^(4*m) ≤ 3^(4*m) := Nat.pow_le_pow_left (by decide) _
  have q : 3^(4*m) ≤ 3^(4*m)*X := Nat.le_mul_of_pos_right _ hX
  rw [mul_assoc 2 (3^(4*m))]
  constructor <;> linarith only [p, pp, q, Nat.zero_le (2^(4*m))]

theorem signal (x X m b : ℕ) (hm : 32 ≤ m) (hb : 8*b ≤ m)
    (hx : 4^m ≤ x) (hy : x ≤ 2*4^m) (hc : Code x X m b) :
    (Hit x (10*m) → Drop X (16*m+b+1)) ∧
    (Drop X (16*m+b+1) → Hit x (12*m+100)) := by
  have hX : 3 ≤ X := calc
    _ ≤ (2:ℕ)^2 := by decide
    _ ≤ 2^(16*m+b) := Nat.pow_le_pow_right (by decide) (by omega)
    _ ≤ X := hc.size.1
  have hx0 : 0 < x := lt_of_lt_of_le (by positivity) hx
  obtain ⟨J,hJ⟩ := hc.copies
  obtain ⟨lo,hi⟩ := compare x X m b J hc hJ (by omega)
  constructor
  · rintro ⟨i,hi',hit⟩
    refine ⟨4*m+(i+2*m), by omega, ?_⟩
    rw [shift, hJ]
    exact hit_forces_drop x X J m m i hx0 hX (by omega) hit (gain x m hm hx) hi
  · rintro ⟨i,hi',drop⟩
    by_contra hn
    by_cases ha : i ≤ 4*m
    · obtain ⟨v,hv⟩ := hc.start
      exact (Nat.not_lt_of_le (ascent _ _ _ _ hv ha)) drop
    obtain ⟨j,hj⟩ := Nat.exists_eq_add_of_le (show 4*m ≤ i by omega)
    rw [hj,shift,hJ] at drop
    by_cases ht : j ≤ 12*m
    · have hg := guarded X x J m b j hb hx0 hy lo hn ht
      have : X ≤ 2^(b+1)*X := Nat.le_mul_of_pos_left _ (by positivity)
      omega
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show 12*m ≤ j by omega)
    rw [hk,shift] at drop
    have hg := guarded X x J m b (12*m) hb hx0 hy lo hn (le_refl _)
    have hpow : (2:ℕ)^k ≤ 2^(b+1) := Nat.pow_le_pow_right (by decide) (by omega)
    have ha' := above_half (f (x+2^(12*m)*J) (12*m)) k
    exact (Nat.not_lt_of_le (le_trans hg ha'))
      (lt_of_le_of_lt (Nat.mul_le_mul_right _ hpow) (Nat.mul_lt_mul_of_pos_left drop (by positivity)))

#print axioms signal

lemma solve_odd (a c t : ℕ) (ha : a%2=1) :
    ∃ u, 0 < u ∧ u ≤ 2^t ∧ ∃ j, a*u+2^t*c = c+2^t*j := by
  induction t with
  | zero => exact ⟨1,by decide,by decide,a,by simp [add_comm]⟩
  | succ t ih =>
    obtain ⟨u,hu,hu',j,hj⟩ := ih
    by_cases h : (j+c)%2=0
    · refine ⟨u,hu,by rw [pow_succ]; omega,(j+c)/2,?_⟩
      rw [pow_succ, mul_assoc _ 2 ((j+c)/2),
          show 2*((j+c)/2)=j+c by omega]
      nlinarith only [hj]
    · refine ⟨u+2^t,by omega,by rw [pow_succ]; omega,(j+c+a)/2,?_⟩
      rw [pow_succ, mul_assoc _ 2 ((j+c+a)/2),
          show 2*((j+c+a)/2)=j+c+a by omega]
      nlinarith only [hj]

lemma encode (x m b H : ℕ) (hm : 32 ≤ m) (hy : x ≤ 2*4^m)
    (hH : 2^b ≤ H) (hH' : H < 2^(b+1)) :
    ∃ u, 0 < u ∧ u ≤ 2^(12*m) ∧
    Code x (2^(4*m)*(u+2^(12*m)*H)-1) m b := by
  have h3 : (3:ℕ)^(4*m)%2 = 1 := by rw [Nat.pow_mod]; simp
  obtain ⟨u,hu,hub,j,hj⟩ := solve_odd (3^(4*m)) (x+1) (12*m) h3
  set v := u+2^(12*m)*H
  set X := 2^(4*m)*v-1
  have hV : 0 < v := by dsimp [v]; positivity
  have hv : X+1=2^(4*m)*v := Nat.sub_add_cancel (show 0 < 2^(4*m)*v by positivity)
  refine ⟨u,hu,hub,?_,⟨v,hv⟩,?_⟩
  · have lo : 2^(12*m+b) < v := by
      rw [pow_add]
      have := Nat.mul_le_mul_left (2^(12*m)) hH
      dsimp [v]; omega
    have hi : v ≤ 2^(12*m+(b+1)) := by
      rw [pow_add]
      have hs := Nat.mul_le_mul_left (2^(12*m)) (show H+1 ≤ 2^(b+1) by omega)
      rw [mul_add,mul_one] at hs
      dsimp [v]; omega
    have l := Nat.mul_lt_mul_of_pos_left lo (show 0 < 2^(4*m) by positivity)
    have p := Nat.mul_le_mul_left (2^(4*m)) hi
    rw [← pow_add, show 4*m+(12*m+b)=16*m+b by omega] at l
    rw [← pow_add, show 4*m+(12*m+(b+1))=16*m+b+1 by omega] at p
    change 2^(16*m+b) ≤ X ∧ X < 2^(16*m+b+1)
    constructor <;> linarith only [hv,l,p]
  · have hl : x+1 ≤ 3^(4*m)*H := by
      have h : 3*4^m ≤ 3^(4*m) := by
        rw [pow_mul]
        have h1 : 3 ≤ 3^m := by
          simpa using (Nat.pow_le_pow_right (show 0 < 3 by decide) (show 1 ≤ m by omega))
        calc
          _ ≤ 3^m*4^m := Nat.mul_le_mul_right _ h1
          _ ≤ _ := by rw [← mul_pow]; exact Nat.pow_le_pow_left (by decide) m
      have h0 : 0 < H := lt_of_lt_of_le (by positivity) hH
      have h1 := Nat.le_mul_of_pos_right (3^(4*m)) h0
      have h2 : 0 < 4^m := by positivity
      omega
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hl
    refine ⟨j+k,?_⟩
    have hg := ones X v (4*m) (4*m) hv (le_refl _)
    simp only [Nat.sub_self, pow_zero, one_mul] at hg
    dsimp [v] at hg
    rw [mul_add, show 3^(4*m)*(2^(12*m)*H)=2^(12*m)*(3^(4*m)*H) by ring,hk] at hg
    nlinarith only [hg,hj]

#print axioms encode

lemma halvings (x j : ℕ) : f (2^j*x) j = x := by
  induction j with
  | zero => simp [f]
  | succ j ih =>
    rw [pow_succ,show j+1=1+j by omega, shift, show 2^j*2*x=2*(2^j*x) by ring]
    have e (z : ℕ) : f (2*z) 1 = z := by simp [f,T]
    rw [e,ih]

lemma pad_hit (x j t : ℕ) (hp : 0 < x) :
    Hit (2^j*x) (j+t) ↔ Hit x t := by
  constructor
  · rintro ⟨i,hi,he⟩
    have h : j ≤ i := by
      by_contra! hl
      have u := above_half (2^j*x) i
      rw [he,mul_one] at u
      have v := Nat.le_mul_of_pos_right (2^j) hp
      have w : 2^i < 2^j := pow_lt_pow_right₀ (by decide) hl
      omega
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le h
    rw [hk,shift,halvings] at he
    exact ⟨k,by omega,he⟩
  · rintro ⟨i,hi,he⟩
    exact ⟨j+i, by omega, by rw [shift,halvings,he]⟩

/-- For a fixed source in [2^k,2^(k+1)), the encoding is indexed
by m, with extra high digits parametrized by H in [2^b,2^(b+1)). -/
def Answer (x k m b H : ℕ) : Prop :=
  ∃ u, 0 < u ∧ u ≤ 2^(12*m) ∧
    let X := 2^(4*m)*(u+2^(12*m)*H)-1
    Code (2^(2*m-k)*x) X m b ∧ Drop X (16*m+b+1)

lemma bounds (x k m : ℕ) (l : 2^k ≤ x) (u : x < 2^(k+1)) (h : k ≤ 2*m) :
    4^m ≤ 2^(2*m-k)*x ∧ 2^(2*m-k)*x ≤ 2*4^m := by
  have a : 2^(2*m-k)*2^k = 4^m := by rw [←pow_add,Nat.sub_add_cancel h,pow_mul]; rfl
  have v := Nat.mul_le_mul_left (2^(2*m-k)) (le_of_lt u)
  rw [pow_succ,←mul_assoc,a,mul_comm (4^m)] at v
  exact ⟨a ▸ Nat.mul_le_mul_left _ l, v⟩

theorem certificate (x k m b H : ℕ) (l : 2^k ≤ x) (u : x < 2^(k+1))
    (hm : 32 ≤ m) (hb : 8*b ≤ m) (hk : k ≤ 2*m)
    (hh : 2^b ≤ H) (hh' : H < 2^(b+1)) :
    (Hit x (8*m+k) → Answer x k m b H) ∧
    (Answer x k m b H → Hit x (10*m+k+100)) := by
  obtain ⟨lo,hi⟩ := bounds x k m l u hk
  have hx : 0 < x := lt_of_lt_of_le (by positivity) l
  constructor
  · intro h
    obtain ⟨v,hv,hv',hc⟩ := encode _ m b H hm hi hh hh'
    refine ⟨v,hv,hv',hc,(signal _ _ _ _ hm hb lo hi hc).1 ?_⟩
    rw [show 10*m=2*m-k+(8*m+k) by omega]
    exact (pad_hit x _ _ hx).2 h
  · rintro ⟨v,_,_,hc,hd⟩
    have h := (signal _ _ _ _ hm hb lo hi hc).2 hd
    rw [show 12*m+100=2*m-k+(10*m+k+100) by omega] at h
    exact (pad_hit x _ _ hx).1 h

theorem fixed_source (x k : ℕ) (l : 2^k ≤ x) (u : x < 2^(k+1)) :
    (∃ t, f x t = 1) ↔
    (∃ m0, ∀ m ≥ m0, ∀ b H, 8*b ≤ m → 2^b ≤ H → H < 2^(b+1) → Answer x k m b H) := by
  constructor
  · rintro ⟨t,ht⟩
    refine ⟨32+k+t, ?_⟩
    intro m hm b H hb h h'
    exact (certificate x k m b H l u (by omega) hb (by omega) h h').1 ⟨t,by omega,ht⟩
  · rintro ⟨m0,h⟩
    specialize h (32+k+m0) (by omega) 0 1 (by omega) (by decide) (by decide)
    obtain ⟨t,_,ht⟩ := (certificate x k (32+k+m0) 0 1 l u (by omega)
      (by omega) (by omega) (by decide) (by decide)).2 h
    exact ⟨t,ht⟩

#print axioms certificate
#print axioms fixed_source
end CollatzSignal
