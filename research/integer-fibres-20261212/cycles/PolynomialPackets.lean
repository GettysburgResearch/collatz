import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
A finite progression test for integer trajectories. The sequence version
takes vanishing high differences as the polynomial condition. Time in the
trajectory hypotheses is indexed backwards from the terminal date.
-/
namespace PolynomialPackets

abbrev Row := ℕ → ℤ

def change (d : ℕ) (f : Row) : Row := fun i => f (i + d) - f i

def diff : ℕ → Row → Row
  | 0, f => f
  | n+1, f => change 1 (diff n f)

theorem diff_add (n m : ℕ) (f : Row) : diff (n+m) f = diff m (diff n f) := by
  induction m with
  | zero => rfl
  | succ m ih => rw [← Nat.add_assoc, diff, ih, diff]

theorem diff_change (n d : ℕ) (f : Row) :
    diff n (change d f) = change d (diff n f) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [diff, ih, diff]
    funext i
    simp only [change]
    rw [show i + 1 + d = i + d + 1 by omega]
    ring

theorem diff_scale (n : ℕ) (x : ℤ) (f : Row) (i : ℕ) :
    diff n (fun j => x * f j) i = x * diff n f i := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    simp only [diff, change, ih]
    ring

def Low (q : ℕ) (f : Row) : Prop := ∀ i, diff q f i = 0

theorem Low.mono {q r : ℕ} {f : Row} (hf : Low q f) (h : q ≤ r) :
    Low r f := by
  induction r, h using Nat.le_induction with
  | base => exact hf
  | succ n _ ih =>
    intro i
    simp only [diff, change, ih _, sub_zero]

theorem Low.divide {q d : ℕ} {f g : Row} {x : ℤ} (hf : Low q f) (hx : x ≠ 0)
    (hg : ∀ i, change d f i = x * g i) : Low q g := by
  intro i
  have eq := congrFun (diff_change q d f) i
  rw [show change d f = _ from funext hg, diff_scale] at eq
  simp only [change, hf _, sub_zero] at eq
  exact (mul_eq_zero.mp eq).resolve_left hx

/-- The polynomial identity (E−1)^q = E^q−1 modulo three for q a power of three. -/
theorem freshman (a : ℕ) (f : Row) (i : ℕ) :
    (3:ℤ) ∣ change (3^a) f i - diff (3^a) f i := by
  induction a generalizing f i with
  | zero => simp [diff]
  | succ a ih =>
    let q := 3^a
    have h1 : (3:ℤ) ∣ change (q*3) f i - change q (change q (change q f)) i := by
      simp only [change]
      rw [show i + q + q + q = i + q*3 by omega]
      omega
    have h2 : (3:ℤ) ∣ change q (change q (change q f)) i -
        change q (change q (diff q f)) i := by
      have p := ih f i
      have r := ih f (i+q)
      have s := ih f (i+q+q)
      simp only [change, q] at p r s ⊢
      omega
    have h3 : (3:ℤ) ∣ change q (change q (diff q f)) i -
        change q (diff q (diff q f)) i := by
      have p := ih (diff q f) i
      have r := ih (diff q f) (i+q)
      simp only [change, q] at p r ⊢
      omega
    have h4 : (3:ℤ) ∣ change q (diff q (diff q f)) i -
        diff q (diff q (diff q f)) i := ih _ _
    rw [pow_succ]
    change (3:ℤ) ∣ change (q*3) f i - diff (q*3) f i
    rw [show q*3=q+q+q by omega, diff_add, diff_add,
      show q+q+q=q*3 by omega]
    omega

theorem Low.period {a d : ℕ} {f : Row} (hf : Low d f) (h : d ≤ 3^a) (i : ℕ) :
    (3:ℤ) ∣ change (3^a) f i := by
  have hh := freshman a f i
  rw [hf.mono h i, sub_zero] at hh
  exact hh

theorem find_unit {a : ℕ} {f : Row} (hf : Low (3^a) f)
    (i : ℕ) (hi : ¬(3:ℤ) ∣ f i) : ∃ j, j < 3^a ∧ ¬(3:ℤ) ∣ f j := by
  induction i using Nat.strong_induction_on with
  | ind i ih =>
    by_cases h : i < 3^a
    · exact ⟨i,h,hi⟩
    have hp : 0 < (3:ℕ)^a := Nat.pow_pos (by decide)
    have hs := hf.period (a:=a) le_rfl (i - 3^a)
    unfold change at hs
    rw [Nat.sub_add_cancel (by omega)] at hs
    exact ih (i-3^a) (by omega) (by omega)

/-- Normalize a nonzero sequence of degree below q by its common 3-adic power. -/
theorem normalize {a : ℕ} (n : ℕ) (f : Row) (hf : Low (3^a) f)
    (hn : ∃ i, f i ≠ 0 ∧ (f i).natAbs ≤ n) :
    ∃ (k : ℕ) (R : Row) (j : ℕ), j < 3^a ∧ ¬(3:ℤ) ∣ R j ∧ Low (3^a) R ∧
        ∀ i, f i = 3^k * R i := by
  induction n generalizing f with
  | zero =>
    obtain ⟨i,h1,h2⟩ := hn
    omega
  | succ n ih =>
    by_cases h : ∃ i, ¬(3:ℤ) ∣ f i
    · obtain ⟨i,hi⟩ := h
      obtain ⟨j,hj,hju⟩ := find_unit hf i hi
      exact ⟨0,f,j,hj,hju,hf,by simp⟩
    have hd (i : ℕ) : (3:ℤ) ∣ f i := by
      by_contra hi
      exact h ⟨i,hi⟩
    let g (i : ℕ) := f i / 3
    have he (i : ℕ) : f i = 3 * g i := by
      rw [mul_comm]
      exact (Int.ediv_mul_cancel (hd i)).symm
    have hg : Low (3^a) g := by
      intro i
      have hfi := hf i
      rw [show f = _ from funext he, diff_scale] at hfi
      omega
    obtain ⟨i,hi,hb⟩ := hn
    have hei := he i
    obtain ⟨k,R,j,hj,hju,hR,hgR⟩ := ih g hg ⟨i,by omega,by omega⟩
    exact ⟨k+1,R,j,hj,hju,hR,fun t => by rw [he, hgR, pow_succ]; ring⟩

theorem diff_triple (n d : ℕ) (f : Row) (i : ℕ) :
    diff n (fun j => f j + f (j+d) + f (j+d+d)) i =
      diff n f i + diff n f (i+d) + diff n f (i+d+d) := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    rw [diff]
    unfold change
    rw [ih, ih, diff]
    simp only [change]
    rw [show i+1+d=i+d+1 by omega, show i+d+1+d=i+d+d+1 by omega]
    ring

theorem lift_step {a h k : ℕ} {P R : Row}
    (hR : Low (3^a) R)
    (he : ∀ i, change (3^(a+h)) P i = 3^(k+h) * R i) :
    ∃ S : Row, Low (3^a) S ∧ (∀ i, (3:ℤ) ∣ S i - R i) ∧
       ∀ i, change (3^(a+(h+1))) P i = 3^(k+(h+1)) * S i := by
  let d := 3^(a+h)
  have hd : 3^a ≤ d := Nat.pow_le_pow_right (by decide) (by omega)
  let T (i : ℕ) := change d R i / 3
  have hT (i : ℕ) : change d R i = 3 * T i := by
    rw [mul_comm]
    exact (Int.ediv_mul_cancel (hR.period hd i)).symm
  have ht : Low (3^a) T := hR.divide (by decide : (3:ℤ) ≠ 0) hT
  let S (i : ℕ) := R i + 2*T i + T (i+d)
  have hs (i : ℕ) : R i + R (i+d) + R (i+d+d) = 3 * S i := by
    have t1 := hT i
    have t2 := hT (i+d)
    unfold S
    unfold change at t1 t2
    omega
  refine ⟨S,?_,?_,?_⟩
  · intro i
    have hi := diff_triple (3^a) d R i
    rw [show (fun j => R j + R (j+d) + R (j+d+d)) = _ from funext hs, diff_scale,
      hR i, hR (i+d), hR (i+d+d)] at hi
    omega
  · intro i
    have hti : (3:ℤ) ∣ change d T i := ht.period hd i
    unfold S
    unfold change at hti
    omega
  · intro i
    have hi : change (3^(a+(h+1))) P i =
        change d P i + change d P (i+d) + change d P (i+d+d) := by
      rw [← Nat.add_assoc, pow_succ]
      simp only [change]
      rw [show i+d+d+d = i + 3^(a+h)*3 by change i+d+d+d=i+d*3; omega]
      ring
    rw [hi, he, he, he, ← mul_add, ← mul_add, hs, ← Nat.add_assoc k h, pow_succ]
    ring


theorem lift_steps {a k : ℕ} {P R : Row} (h : ℕ)
    (hR : Low (3^a) R)
    (he : ∀ i, change (3^a) P i = 3^k * R i) :
    ∃ S : Row, Low (3^a) S ∧ (∀ i, (3:ℤ) ∣ S i - R i) ∧
       ∀ i, change (3^(a+h)) P i = 3^(k+h) * S i := by
  induction h with
  | zero => exact ⟨R, hR, by simp, he⟩
  | succ h ih =>
    obtain ⟨T, hT, ht, et⟩ := ih
    obtain ⟨S,hS,hs,es⟩ := lift_step hT et
    exact ⟨S,hS, fun i => by have := hs i; have := ht i; omega, es⟩

theorem walk {b : ℤ} {d : ℕ} {P R : Row}
    (he : ∀ i, change d P i = b * R i)
    (hr : ∀ i, (3:ℤ) ∣ change d R i) (i w : ℕ) :
    ∃ x : ℤ, P (i+d*w) - P i = b*x ∧ (3:ℤ) ∣ x - (w:ℤ)*R i ∧
      (3:ℤ) ∣ R (i+d*w) - R i := by
  induction w with
  | zero => exact ⟨0, by simp⟩
  | succ w ih =>
    obtain ⟨x,hx,h1,h2⟩ := ih
    have ei := he (i+d*w)
    have ri := hr (i+d*w)
    unfold change at ei ri
    rw [Nat.mul_succ, ← Nat.add_assoc]
    refine ⟨x+R (i+d*w), ?_, ?_, by omega⟩
    · rw [mul_add, ← hx, ← ei]
      ring
    · rw [Int.natCast_succ, add_mul, one_mul]
      omega

theorem walk_unit {b : ℤ} {d : ℕ} {P R : Row}
    (he : ∀ i, change d P i = b * R i)
    (hr : ∀ i, (3:ℤ) ∣ change d R i)
    (i w : ℕ) (hi : ¬ (3:ℤ) ∣ R i) (hw : ¬ (3:ℤ) ∣ w) :
    ∃ x : ℤ, P (i+d*w) - P i = b*x ∧ ¬(3:ℤ) ∣ x := by
  obtain ⟨x,hx,h1,_⟩ := walk he hr i w
  refine ⟨x,hx,?_⟩
  intro h
  have hh : (3:ℤ) ∣ (w:ℤ) * R i := by omega
  have ha := Int.emod_eq_zero_of_dvd hh
  rw [Int.mul_emod] at ha
  have hs : (w:ℤ)%3=1 ∨ (w:ℤ)%3=2 := by omega
  rcases hs with hs|hs <;> rw [hs] at ha <;> omega

/-- Equal modulo 3^k but unequal modulo 3^(k+2). -/
def Separated (k : ℕ) (x y : ℤ) : Prop :=
  ∃ z : ℤ, x-y = 3^k*z ∧ ¬(9:ℤ) ∣ z

theorem extract {a k i : ℕ} {P R : Row} (h : ℕ)
    (hR : Low (3^a) R) (hi : ¬(3:ℤ) ∣ R i)
    (he : ∀ j, change (3^a) P j = 3^k * R j) (v w : ℕ) (hv : v < w) (hw : w < 8) :
    Separated (k+h) (P (i+3^(a+h)*w)) (P (i+3^(a+h)*v)) := by
  obtain ⟨S,hS,hs,es⟩ := lift_steps h hR he
  let d := 3^(a+h)
  let j := i+d*v
  have hd : 3^a ≤ d := Nat.pow_le_pow_right (by decide) (by omega)
  have ps : ∀ t, (3:ℤ) ∣ change d S t := hS.period hd
  have sj : (3:ℤ) ∣ S j - S i := (walk es ps i v).choose_spec.2.2
  have hj : ¬(3:ℤ) ∣ S j := by have := hs i; omega
  change Separated (k+h) (P (i+d*w)) (P j)
  have hiw : i+d*w = j+d*(w-v) := by
    unfold j
    rw [Nat.add_assoc, ← Nat.mul_add, Nat.add_sub_cancel' hv.le]
  by_cases hwv : (3:ℤ) ∣ ((w-v:ℕ):ℤ)
  · let t := (w-v)/3
    have hvt : w-v = 3*t := by unfold t; omega
    have htu : ¬(3:ℤ) ∣ (t:ℤ) := by omega
    obtain ⟨T,hT,ht,et⟩ := lift_step hS es
    have htj : ¬(3:ℤ) ∣ T j := by have := ht j; omega
    have htq : 3^a ≤ 3^(a+(h+1)) := Nat.pow_le_pow_right (by decide) (by omega)
    obtain ⟨x,hx,hxu⟩ := walk_unit et (hT.period htq) j t htj htu
    rw [hiw, hvt, ← Nat.mul_assoc]
    rw [← Nat.add_assoc a, pow_succ, ← Nat.add_assoc k, pow_succ] at hx
    exact ⟨3*x, hx.trans (mul_assoc _ _ _), by omega⟩
  · obtain ⟨x,hx,hxu⟩ := walk_unit es ps j (w-v) hj hwv
    rw [hiw]
    exact ⟨x,hx, by omega⟩


/-- In the reverse indexing, w t is the denominator (2 or 4) leaving
date −(t+1) and arriving at date −t. Each j is an unrelated pair. -/
structure Pairs (N M : ℕ) where
  w : ℕ → ℤ
  D : ℕ → Row
  c : ℕ → Row
  e : ℕ → Row
  wind : ∀ t < N, w t = 2 ∨ w t = 4
  no11 : ∀ t, t+2 ≤ N → w t = 2 → w (t+1) = 4
  no222 : ∀ t, t+3 ≤ N → w t = 4 → w (t+1) = 4 → w (t+2) = 2
  tags : ∀ t < N, ∀ j < M, 1 ≤ c t j ∧ c t j ≤ 2 ∧ 1 ≤ e t j ∧ e t j ≤ 2
  rise : ∀ t, t+2 ≤ N → w (t+1) = 2 →
    ∀ j < M, c (t+1) j ≤ c t j ∧ e (t+1) j ≤ e t j
  step : ∀ t < N, ∀ j < M, w t * D t j = 3 * D (t+1) j + (c t j - e t j)

namespace Pairs

variable {N M : ℕ} (X : Pairs N M)

theorem triangle (k : ℕ) (hk : k+4 ≤ N) :
    ∃ h : ℕ, h ≤ 2 ∧ X.w (k+h) = 4 ∧ X.w (k+h+1) = 2 := by
  rcases X.wind k (by omega) with h|h
  · have h1 := X.no11 k (by omega) h
    rcases X.wind (k+2) (by omega) with h2|h2
    · exact ⟨1,by omega,h1,h2⟩
    · exact ⟨2,by omega,h2,X.no222 (k+1) (by omega) h1 h2⟩
  · rcases X.wind (k+1) (by omega) with h1|h1
    · exact ⟨0,by omega,h,h1⟩
    · exact ⟨1,by omega,h1,X.no222 k (by omega) h h1⟩

theorem missing (t : ℕ) (ht : t+2 ≤ N)
    (h1 : X.w t = 4) (h2 : X.w (t+1) = 2) (j : ℕ) (hj : j < M) :
    X.D t j % 9 ≠ 1 ∧ X.D t j % 9 ≠ 8 := by
  have s1 := X.step t (by omega) j hj
  have s2 := X.step (t+1) (by omega) j hj
  rw [h1] at s1
  rw [h2] at s2
  have t1 := X.tags t (by omega) j hj
  have t2 := X.tags (t+1) (by omega) j hj
  have tr := X.rise t ht h2 j hj
  have tags (a b : ℤ) (ha : 1 ≤ a) (hb : b ≤ 2) (hab : a ≤ b) :
       3*a+2*b = 5 ∨ 3*a+2*b = 7 ∨ 3*a+2*b = 10 := by by_cases h : a = 1 <;> omega
  have hc := tags _ _ t2.1 t1.2.1 tr.1
  have he := tags _ _ t2.2.2.1 t1.2.2.2 tr.2
  rcases hc with hc|hc|hc <;> rcases he with he|he|he <;> omega

theorem go_back {t k v w : ℕ} (ht : t < N) (hv : v < M) (hw : w < M)
    (hs : Separated (k+1) (X.D t w) (X.D t v)) :
    Separated k (X.D (t+1) w) (X.D (t+1) v) := by
  obtain ⟨z,hz,hn⟩ := hs
  have sv := X.step t ht v hv
  have sw := X.step t ht w hw
  have tv := X.tags t ht v hv
  have tw := X.tags t ht w hw
  rw [pow_succ', mul_assoc] at hz
  refine ⟨X.w t*z,?_,?_⟩
  · rcases X.wind t ht with h|h <;> rw [h] at sv sw ⊢ <;>
      rw [mul_left_comm] <;> omega
  · rcases X.wind t ht with h|h <;> rw [h] <;> omega

theorem separate {u k v w : ℕ} (hu : u ≤ N) (hv : v < M) (hw : w < M)
    (hs : Separated (k+u) (X.D 0 w) (X.D 0 v)) :
    Separated k (X.D u w) (X.D u v) := by
  induction u generalizing k with
  | zero => exact hs
  | succ u ih =>
    rw [show k+(u+1)=k+1+u by omega] at hs
    exact X.go_back hu hv hw (ih (by omega) hs)

theorem no_eight {t : ℕ} (ht : t+2 ≤ N) (h1 : X.w t = 4) (h2 : X.w (t+1) = 2)
    (J : Fin 8 → ℕ) (hj : ∀ i, J i < M)
    (hsep : ∀ i j, i < j → Separated t (X.D 0 (J j)) (X.D 0 (J i))) : False := by
  let Z (i : Fin 8) : ℤ := X.D t (J i) % 9
  have mask (i : Fin 8) : Z i ≠ 1 ∧ Z i ≠ 8 := X.missing t ht h1 h2 (J i) (hj i)
  let g (i : Fin 8) : Fin 7 := ⟨(Z i).toNat - 1, by have := mask i; unfold Z at *; omega⟩
  have neq (i j : Fin 8) (h : i < j) : g i ≠ g j := by
    intro hg
    have hh := congrArg Fin.val hg
    change (Z i).toNat - 1 = (Z j).toNat - 1 at hh
    have hi := mask i
    have hj' := mask j
    have hs : Separated 0 (X.D t (J j)) (X.D t (J i)) :=
      X.separate (by omega) (hj i) (hj j) (by rw [zero_add]; exact hsep i j h)
    obtain ⟨z,hz,hn⟩ := hs
    simp only [pow_zero, one_mul] at hz
    unfold Z at hi hj' hh
    omega
  obtain ⟨i,j,hn,he⟩ := Fintype.exists_ne_map_eq_of_card_lt g (by simp)
  rcases hn.lt_or_gt with h|h
  · exact neq i j h he
  · exact neq j i h he.symm

end Pairs


/-- Given q=3^a, a sequence P of degree at most q has its q-stride
difference of degree below q. If the first 64q values occur in the
terminal list of a common-calendar family with 4 spare past dates
beyond the diameter, this q-stride difference vanishes identically. -/
theorem exclusion {a N : ℕ} (X : Pairs N (64*3^a))
    (hn : 4 ≤ N) (P : Row) (hl : Low (3^a) (change (3^a) P))
    (he : ∀ j < 64*3^a, P j = X.D 0 j)
    (hb : ∀ i < 3^a, (change (3^a) P i).natAbs ≤ 3^(N-4))
    (r : ℕ) : change (3^a) P r = 0 := by
  by_contra hr
  obtain ⟨k,R,i,hi,hu,hR,hPR⟩ :=
    normalize (change (3^a) P r).natAbs _ hl ⟨r,hr,le_rfl⟩
  have hk : k + 4 ≤ N := by
    have hpow : (3:ℕ)^k ≤ 3^(N-4) := by
      have mm := hb i hi
      rw [hPR, Int.natAbs_mul, Int.natAbs_pow] at mm
      have hmu : 1 ≤ (R i).natAbs := by omega
      have hhh := Nat.mul_le_mul_left (3^k) hmu
      rw [Nat.mul_one] at hhh
      exact hhh.trans mm
    have hkk := (pow_le_pow_iff_right₀ (by decide : 1 < (3:ℕ))).mp hpow
    omega
  obtain ⟨h,hh,h1,h2⟩ := X.triangle k hk
  let J (v : Fin 8) := i + 3^(a+h) * v.val
  have hj (v : Fin 8) : J v < 64*3^a := by
    have hp := Nat.pow_le_pow_right (by decide : 0 < 3) hh
    have hv : v.val ≤ 7 := by omega
    have hm := Nat.mul_le_mul (Nat.mul_le_mul_left (3^a) hp) hv
    unfold J
    rw [pow_add]
    norm_num at hm
    omega
  refine X.no_eight (by omega) h1 h2 J hj ?_
  intro v w hv
  rw [← he _ (hj w), ← he _ (hj v)]
  exact extract h hR hu hPR v.val w.val hv w.isLt



theorem zero_increment {f : Row} (h : ∀ i, change 1 f i = 0) (j : ℕ) :
    f j = f 0 := by
  induction j with
  | zero => rfl
  | succ j ih =>
    have hj := h j
    unfold change at hj
    omega

theorem Low.change {n : ℕ} {f : Row} (h : Low (n+1) f) (d : ℕ) :
    Low n (PolynomialPackets.change d f) := by
  intro i
  rw [diff_change]
  unfold PolynomialPackets.change
  exact sub_eq_zero.mpr ((zero_increment h (i+d)).trans (zero_increment h i).symm)

theorem Low.periodic {n d : ℕ} {f : Row} (hf : Low n f) (hd : 0 < d)
    (hp : ∀ i, f (i+d) = f i) (j : ℕ) : f j = f 0 := by
  induction n generalizing f j with
  | zero => exact (hf j).trans (hf 0).symm
  | succ n ih =>
    have hstep (i : ℕ) : PolynomialPackets.change 1 f i = PolynomialPackets.change 1 f 0 := by
      refine ih (hf.change 1) ?_ i
      intro t
      unfold PolynomialPackets.change
      rw [show t+d+1=t+1+d by omega, hp, hp]
    have he (i : ℕ) : f i = f 0 + (i:ℤ) * (f 1 - f 0) := by
      induction i with
      | zero => simp
      | succ i ihi =>
        have hi := hstep i
        unfold PolynomialPackets.change at hi
        rw [Nat.zero_add] at hi
        rw [Int.natCast_succ, add_mul, one_mul]
        omega
    have hd0 : (d:ℤ) * (f 1-f 0) = 0 := by
      have hh := hp 0
      have he' := he d
      rw [Nat.zero_add] at hh
      omega
    have h01 := (mul_eq_zero.mp hd0).resolve_left (by omega)
    rw [he j, h01, mul_zero, add_zero]

def antiderivative (x : ℤ) (f : Row) : Row
  | 0 => x
  | i+1 => antiderivative x f i + f i

theorem finite_extension {n m : ℕ} (f : Row) (hm : n ≤ m)
    (hf : ∀ i, i+n < m → diff n f i = 0) :
    ∃ P : Row, Low n P ∧ ∀ i < m, P i = f i := by
  induction n generalizing m f with
  | zero =>
    exact ⟨fun _ => 0, fun _ => rfl, fun i hi => (hf i hi).symm⟩
  | succ n ih =>
    have hdiff (g : Row) : diff (n+1) g = diff n (change 1 g) := by
      rw [diff, diff_change]
    obtain ⟨Q,hq,he⟩ := ih (change 1 f) (m:=m-1) (by omega)
      (fun i hi => by rw [← hdiff]; exact hf i (by omega))
    let P := antiderivative (f 0) Q
    have hp : change 1 P = Q := by
      funext i
      simp [change,P,antiderivative]
    refine ⟨P, ?_, ?_⟩
    · intro i
      rw [hdiff, hp, hq i]
    · intro i hi
      induction i with
      | zero => rfl
      | succ i ihi =>
        have hi' := ihi (by omega)
        have he' := he i (by omega)
        unfold change at he'
        have hei := congrFun hp i
        unfold change at hei
        omega

/-- Finite packet form. If the differences of order 3^a+1 vanish
on their full available range, the terminal signed difference is constant. -/
theorem constant_packet {a N : ℕ} (X : Pairs N (64*3^a)) (hn : 4 ≤ N)
    (hb : ∀ i < 3^a, (change (3^a) (X.D 0) i).natAbs ≤ 3^(N-4))
    (hf : ∀ i, i+(3^a+1) < 64*3^a → diff (3^a+1) (X.D 0) i = 0)
    (j : ℕ) (hj : j < 64*3^a) : X.D 0 j = X.D 0 0 := by
  have hq : 0 < (3:ℕ)^a := Nat.pow_pos (by decide)
  obtain ⟨P,hP,he⟩ := finite_extension (X.D 0) (by omega) hf
  have hh (i : ℕ) (hi : i < 3^a) : (change (3^a) P i).natAbs ≤ 3^(N-4) := by
    unfold change
    rw [he _ (by omega), he _ (by omega)]
    exact hb i hi
  have hp (i : ℕ) : P (i+3^a) = P i :=
    sub_eq_zero.mp (exclusion X hn P (hP.change (3^a)) he hh i)
  rw [← he _ hj, ← he 0 (by omega)]
  exact hP.periodic hq hp j

end PolynomialPackets
