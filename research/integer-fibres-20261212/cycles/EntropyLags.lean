import Mathlib.Data.Int.ModEq
import PolynomialPackets

/-!
Finite unit-recurrence test of EntropyLags.md, §5. A recurrence
of order one or two can be padded by factors T−1 to order three.
Use integral representatives of the coefficients through precision
3^(L+4). The mod-three period for all cubic laws with a unit last
term is proved here, including the finite check over 18 triples.
-/
namespace EntropyLags
open PolynomialPackets

structure Law where
  a : ℤ
  b : ℤ
  c : ℤ

def Sol (r : Law) (f : Row) : Prop :=
  ∀ j, f (j+3) = r.a * f (j+2) + r.b * f (j+1) + r.c * f j

def Period (r : Law) (q : ℕ) : Prop :=
  ∀ f, Sol r f → ∀ j, (3:ℤ) ∣ change q f j

variable {r : Law} {q L : ℕ} {P R : Row}

lemma Sol.shift (h : Sol r P) (n : ℕ) : Sol r (fun j => P (j+n)) := by
  intro i
  simpa only [show i+3+n = i+n+3 by omega, show i+2+n = i+n+2 by omega,
      show i+1+n = i+n+1 by omega] using h (i+n)

lemma Sol.sub (h : Sol r P) (h' : Sol r R) : Sol r (fun i => P i - R i) := by
  intro i
  simp only [h i,h' i]
  ring

lemma Sol.sum (h : Sol r P) (h' : Sol r R) : Sol r (fun i => P i + R i) := by
  intro i
  simp only [h i,h' i]
  ring

lemma Sol.divide (h : Sol r P) (e : ∀ i, P i = 3 * R i) : Sol r R := by
  intro i
  have hh := h i
  simp only [e] at hh
  apply mul_left_cancel₀ (by decide : (3:ℤ) ≠ 0)
  rw [hh]
  ring

lemma Sol.unit (h : Sol r R) (n : ℕ) (hn : ¬(3:ℤ) ∣ R n) :
    ∃ j < 3, ¬(3:ℤ) ∣ R j := by
  by_contra bad
  have init (j : ℕ) (hj : j < 3) : (3:ℤ) ∣ R j := by
    by_contra hu
    exact bad ⟨j,hj,hu⟩
  apply hn
  clear hn
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases small : n < 3
    · exact init _ small
    obtain ⟨i, rfl⟩ : ∃ i, n = i+3 := ⟨n-3, by omega⟩
    rw [h]
    obtain ⟨a,ha⟩ := ih (i+2) (by omega)
    obtain ⟨b,hb⟩ := ih (i+1) (by omega)
    obtain ⟨c,hc⟩ := ih i (by omega)
    exact ⟨r.a*a + r.b*b + r.c*c, by rw [ha,hb,hc]; ring⟩

lemma Sol.normalize (h : Sol r P) (n : ℕ) (hn : ¬(3:ℤ)^L ∣ P n) :
    ∃ k < L, ∃ S, Sol r S ∧ (∃ j < 3, ¬(3:ℤ) ∣ S j) ∧ ∀ i, P i = 3^k * S i := by
  induction L generalizing P with
  | zero => simp at hn
  | succ l ih =>
    by_cases bad : ∃ i, ¬(3:ℤ) ∣ P i
    · obtain ⟨i,hi⟩ := bad
      exact ⟨0,by omega,P,h,h.unit i hi,by simp⟩
    push Not at bad
    let T (i : ℕ) := P i / 3
    have hT (i : ℕ) : P i = 3 * T i := by
      rw [mul_comm]
      exact (Int.ediv_mul_cancel (bad i)).symm
    have ht : ¬(3:ℤ)^l ∣ T n := by
      intro hd
      apply hn
      rw [pow_succ',hT]
      exact mul_dvd_mul_left _ hd
    obtain ⟨k,hk,S,hs,hu,he⟩ := ih (h.divide hT) ht
    exact ⟨k+1,by omega,S,hs,hu,fun i => by rw [hT,he,pow_succ',mul_assoc]⟩

lemma Period.mul (h : Period r q) (m : ℕ) : Period r (q*m) := by
  intro f hf j
  induction m with
  | zero => simp [change]
  | succ m ih =>
    have hh := h f hf (j+q*m)
    unfold change at *
    rw [Nat.mul_succ,← Nat.add_assoc]
    omega


/-- Coefficients for a shifted term in a cubic recurrence. -/
def coeff (a b c : ℤ) : ℕ → ℤ × ℤ × ℤ
  | 0 => (1,0,0)
  | n+1 =>
    let (x,y,z) := coeff a b c n
    (z*c,x+z*b,y+z*a)

lemma coeff_law {a b c : ℤ} (ha : a ≡ r.a [ZMOD 3])
    (hb : b ≡ r.b [ZMOD 3]) (hc : c ≡ r.c [ZMOD 3]) (h : Sol r P)
    (j n : ℕ) :
    let (x,y,z) := coeff a b c n
    x * P j + y * P (j+1) + z * P (j+2) ≡ P (j+n) [ZMOD 3] := by
  induction n generalizing j with
  | zero => simp [coeff]
  | succ n ih =>
    have prev := ih (j+1)
    rw [coeff]
    obtain ⟨x,y,z,he⟩ : ∃ x y z, coeff a b c n = (x,y,z) := by
      generalize coeff a b c n = val
      exact ⟨val.1,val.2.1,val.2.2,rfl⟩
    rw [he] at prev ⊢
    dsimp only at prev ⊢
    rw [h j] at prev
    rw [show j+(n+1)=j+1+n by omega]
    apply Int.ModEq.trans _ prev
    have e := (((Int.ModEq.refl z).mul hc).mul (Int.ModEq.refl (P j))).add
      (((Int.ModEq.refl x).add ((Int.ModEq.refl z).mul hb)).mul
        (Int.ModEq.refl (P (j+1))))
    apply Int.ModEq.trans (e.add (((Int.ModEq.refl y).add
      ((Int.ModEq.refl z).mul ha)).mul (Int.ModEq.refl (P (j+2)))))
    ring_nf
    exact Int.ModEq.refl _

def red (t : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ :=
  (t.1 % 3,t.2.1 % 3,t.2.2 % 3)

set_option maxRecDepth 4000 in
set_option maxHeartbeats 2000000 in
lemma periods_small : ∀ a b : Fin 3, ∀ c : Fin 2,
    red (coeff a.val b.val (c.val+1) 24) = (1,0,0) ∨
    red (coeff a.val b.val (c.val+1) 26) = (1,0,0) := by
  decide +kernel

lemma coeff_period {a b c : ℤ} {n : ℕ}
    (ha : a ≡ r.a [ZMOD 3]) (hb : b ≡ r.b [ZMOD 3]) (hc : c ≡ r.c [ZMOD 3])
    (e : red (coeff a b c n) = (1,0,0)) : Period r n := by
  intro f hf i
  have law := coeff_law ha hb hc hf i n
  obtain ⟨x,y,z,he⟩ : ∃ x y z, coeff a b c n = (x,y,z) := by
    generalize coeff a b c n = val
    exact ⟨val.1,val.2.1,val.2.2,rfl⟩
  rw [he] at law e
  dsimp only at law
  simp only [red,Prod.mk.injEq] at e
  have hx : (1:ℤ) ≡ x [ZMOD 3] := e.1.symm
  have hy : (0:ℤ) ≡ y [ZMOD 3] := e.2.1.symm
  have hz : (0:ℤ) ≡ z [ZMOD 3] := e.2.2.symm
  have expr := ((hx.mul (Int.ModEq.refl (f i))).add
      (hy.mul (Int.ModEq.refl (f (i+1))))).add (hz.mul (Int.ModEq.refl (f (i+2))))
  simp only [one_mul,zero_mul,add_zero] at expr
  exact Int.modEq_iff_dvd.mp (expr.trans law)

lemma period_three (unit : ¬(3:ℤ) ∣ r.c) : Period r 11232 := by
  let a : Fin 3 := ⟨(r.a%3).toNat,by omega⟩
  let b : Fin 3 := ⟨(r.b%3).toNat,by omega⟩
  let c : Fin 2 := ⟨(r.c%3).toNat-1,by omega⟩
  have ha : (a.val:ℤ) ≡ r.a [ZMOD 3] := by
    rw [show (a.val:ℤ) = r.a % 3 by unfold a; dsimp; omega]
    exact Int.mod_modEq _ _
  have hb : (b.val:ℤ) ≡ r.b [ZMOD 3] := by
    rw [show (b.val:ℤ) = r.b % 3 by unfold b; dsimp; omega]
    exact Int.mod_modEq _ _
  have hc : (c.val:ℤ)+1 ≡ r.c [ZMOD 3] := by
    rw [show (c.val:ℤ)+1 = r.c % 3 by unfold c; dsimp; omega]
    exact Int.mod_modEq _ _
  rcases periods_small a b c with h|h
  · exact (coeff_period ha hb hc h).mul 468
  · exact (coeff_period ha hb hc h).mul 432


lemma triple {d k : ℕ} (per : Period r d) (hR : Sol r R)
    (he : ∀ i, change d P i = 3^k * R i) :
    ∃ S, Sol r S ∧ (∀ i, (3:ℤ) ∣ S i - R i) ∧
                ∀ i, change (d*3) P i = 3^(k+1) * S i := by
  let T (i : ℕ) := change d R i / 3
  have hT (i : ℕ) : change d R i = 3*T i := by
    rw [mul_comm]
    exact (Int.ediv_mul_cancel (per R hR i)).symm
  have ht : Sol r T := ((hR.shift d).sub hR).divide hT
  let S (i : ℕ) := R i + (T i + T i) + T (i+d)
  have hs (i : ℕ) : R i + R (i+d) + R (i+d+d) = 3*S i := by
    have e := hT i
    have f := hT (i+d)
    unfold S
    unfold change at e f
    omega
  refine ⟨S, (hR.sum (ht.sum ht)).sum (ht.shift d), ?_, ?_⟩
  · intro i
    have hu := per T ht i
    unfold S
    unfold change at hu
    omega
  · intro i
    have step : change (d*3) P i =
        change d P i + change d P (i+d) + change d P (i+d+d) := by
      simp only [change]
      rw [show i+d+d+d = i+d*3 by omega]
      ring
    rw [step, he, he, he, ← mul_add, ← mul_add, hs, pow_succ]
    ring

lemma lift {k : ℕ} (per : Period r q) (hR : Sol r R)
    (he : ∀ i, change q P i = 3^k * R i) (a : ℕ) :
    ∃ S, Sol r S ∧ (∀ i, (3:ℤ) ∣ S i - R i) ∧
               ∀ i, change (q*3^a) P i = 3^(k+a) * S i := by
  induction a with
  | zero => exact ⟨R,hR,by simp,by simpa⟩
  | succ a ih =>
    obtain ⟨S,hS,hs,es⟩ := ih
    obtain ⟨T,hT,ht,et⟩ := triple (per.mul _) hS es
    refine ⟨T,hT,fun i => ?_,?_⟩
    · have := hs i
      have := ht i
      omega
    · rw [pow_succ,← Nat.mul_assoc,← Nat.add_assoc]
      exact et


lemma separation {k i : ℕ} (per : Period r q) (hR : Sol r R)
    (he : ∀ j, change q P j = 3^k * R j)
    (hi : ¬(3:ℤ) ∣ R i) (a v w : ℕ) (hv : v < w) (hw : w < 8) :
    Separated (k+a) (P (i+q*3^a*w)) (P (i+q*3^a*v)) := by
  obtain ⟨S,hS,hs,es⟩ := lift per hR he a
  let d := q*3^a
  let j := i+d*v
  have hd : Period r d := per.mul _
  have ps := hd S hS
  have sj : (3:ℤ) ∣ S j - S i := (walk es ps i v).choose_spec.2.2
  have hj : ¬(3:ℤ) ∣ S j := by have := hs i; omega
  change Separated (k+a) (P (i+d*w)) (P j)
  have hiw : i+d*w = j+d*(w-v) := by
    unfold j
    rw [Nat.add_assoc, ← Nat.mul_add, Nat.add_sub_cancel' hv.le]
  by_cases hwv : (3:ℤ) ∣ ((w-v:ℕ):ℤ)
  · let t := (w-v)/3
    have hvt : w-v = 3*t := by unfold t; omega
    have htu : ¬(3:ℤ) ∣ (t:ℤ) := by omega
    obtain ⟨T,hT,ht,et⟩ := triple hd hS es
    have htj : ¬(3:ℤ) ∣ T j := by have := ht j; omega
    obtain ⟨x,hx,hxu⟩ := walk_unit et (hd.mul 3 T hT) j t htj htu
    rw [hiw, hvt, ← Nat.mul_assoc]
    rw [pow_succ] at hx
    exact ⟨3*x, hx.trans (mul_assoc _ _ _), by omega⟩
  · obtain ⟨x,hx,hxu⟩ := walk_unit es ps j (w-v) hj hwv
    rw [hiw]
    exact ⟨x,hx,by omega⟩

lemma change_representatives {b n : ℕ} {x x' y y' : ℤ} (h : b+2 ≤ n)
    (hxy : Separated b x y)
    (hx : (3:ℤ)^n ∣ x' - x) (hy : (3:ℤ)^n ∣ y' - y) :
    Separated b x' y' := by
  obtain ⟨z,hz,hu⟩ := hxy
  obtain ⟨u,eu⟩ := dvd_trans (pow_dvd_pow (3:ℤ) h) hx
  obtain ⟨v,ev⟩ := dvd_trans (pow_dvd_pow (3:ℤ) h) hy
  rw [pow_add] at eu ev
  refine ⟨z+9*(u-v),?_,by omega⟩
  rw [show x'-y' = (x'-x)-(y'-y)+(x-y) by ring, eu, ev, hz]
  ring

/-- Generalized stride test for a fixed-order unit recurrence, for any
period modulo three valid for all choices of the initial three values. -/
theorem unit_stride {M : ℕ} (X : Pairs (L+4) M) (per : Period r q)
    (size : 3+64*q ≤ M) (sol : Sol r P)
    (model : ∀ j < M, (3:ℤ)^(L+4) ∣ X.D 0 j - P j)
    (j : ℕ) (hj : j+q < M) : (3:ℤ)^L ∣ X.D 0 (j+q)-X.D 0 j := by
  have hp : (3:ℤ)^L ∣ change q P j := by
    by_contra bad
    have hsol : Sol r (change q P) := (sol.shift q).sub sol
    obtain ⟨k,hk,R,hR,⟨i,hi,hu⟩,he⟩ := hsol.normalize j bad
    obtain ⟨a,ha,h1,h2⟩ := X.triangle k (by omega)
    let J (w : Fin 8) := i+q*3^a*w.val
    have good (w : Fin 8) : J w < M := by
      have hp3 : (3:ℕ)^a ≤ 9 := Nat.pow_le_pow_right (by decide) ha
      have hb : w.val ≤ 7 := by omega
      have hx := Nat.mul_le_mul (Nat.mul_le_mul_left q hp3) hb
      unfold J
      omega
    refine X.no_eight (by omega) h1 h2 J good ?_
    intro v w hv
    apply change_representatives (by omega : k+a+2 ≤ L+4) _ (model _ (good w)) (model _ (good v))
    exact separation per hR he hu a v.val w.val hv w.isLt
  have hd : (3:ℤ)^L ∣ 3^(L+4) := pow_dvd_pow _ (by omega)
  obtain ⟨a,ha⟩ := dvd_trans hd (model (j+q) hj)
  obtain ⟨b,hb⟩ := dvd_trans hd (model j (by omega))
  obtain ⟨c,hc⟩ := hp
  unfold change at hc
  exact ⟨a-b+c,by rw [show X.D 0 (j+q)-X.D 0 j =
      (X.D 0 (j+q)-P (j+q))-(X.D 0 j-P j)+(P (j+q)-P j) by ring, ha,hb,hc];ring⟩

/-- The period hypothesis has been discharged here. -/
theorem universal_stride {M : ℕ} (X : Pairs (L+4) M)
    (unit : ¬(3:ℤ) ∣ r.c) (size : 3+64*11232 ≤ M) (sol : Sol r P)
    (model : ∀ j < M, (3:ℤ)^(L+4) ∣ X.D 0 j - P j)
    (j : ℕ) (hj : j+11232 < M) :
    (3:ℤ)^L ∣ X.D 0 (j+11232)-X.D 0 j :=
  unit_stride X (period_three unit) size sol model j hj

/-- Moving the slope to the low columns, once a central component vanishes. -/
theorem bounded_edge {x y r C L K : ℕ}
    (hx : L ≤ x) (hC : C = r*K + 2)
    (exclude : ¬(∀ j ≤ K, y+r*j+2 ≤ x ∧ y+r*j+2 ≤ L))
    (j : ℕ) (hj : C ≤ r*j) : L ≤ min x (y+r*j) := by
  by_cases h : L ≤ y+C
  · omega
  · exfalso
    apply exclude
    intro u hu
    have := Nat.mul_le_mul_left r hu
    omega

theorem margins :
    (3:ℕ)^665 > 2^1054 ∧
    ((1054/665-829/1000*(11/10))/(3-11/10) : ℚ) > 35/100 ∧
    ((1054/665-829/1000*(3/2))/(3-3/2) : ℚ) > 22/100 ∧
    (829/1000-1054/665/3 : ℚ) < 31/100 ∧
    (829/1000-1054/665/2 : ℚ) < 4/100 ∧
    (3-3*(17/20) : ℚ) < 11/10 ∧
    (3-17/10 : ℚ) < 3/2 := by
  refine ⟨by decide +kernel,?_⟩
  norm_num

#print axioms period_three
#print axioms universal_stride
#print axioms bounded_edge
#print axioms margins
end EntropyLags
