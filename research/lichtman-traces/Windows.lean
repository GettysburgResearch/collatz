import TraceEight
import Mathlib.Data.Nat.ModEq

/-! Two nearby matches to the Frobenius orbit of 1 force alignment. -/

namespace ShortTrace
open TraceEight

def readsOne (k x : ℕ) : Prop := ∃ p < k, x ≡ 2^p [MOD 2^k-1]

lemma wrap {k : ℕ} (_hk : 0 < k) : 2^k ≡ 1 [MOD 2^k-1] := by
  have h : 1 ≤ 2^k := Nat.one_le_pow _ _ (by decide)
  exact ((Nat.modEq_iff_dvd' h).mpr (dvd_refl _)).symm

lemma rotate {k : ℕ} (hk : 0 < k) (i : ℕ) : readsOne k (2^i) := by
  refine ⟨i%k, Nat.mod_lt _ hk, ?_⟩
  calc
    _ = 2^(i%k + k*(i/k)) := by rw [Nat.mod_add_div]
    _ ≡ 2^(i%k) * 1^(i/k) [MOD 2^k-1] := by
       rw [pow_add, pow_mul]
       exact ((wrap hk).pow (i/k)).mul_left _
    _ = _ := by simp

lemma rotate_mul {k x : ℕ} (hx : readsOne k x) (i : ℕ) : readsOne k (2^i*x) := by
  obtain ⟨p, hp, h⟩ := hx
  obtain ⟨r, hr, hg⟩ := rotate (by omega : 0 < k) (i+p)
  rw [pow_add] at hg
  exact ⟨r, hr, (h.mul_left _).trans hg⟩

lemma reads_congr {k x y : ℕ} (hx : readsOne k x) (h : y ≡ x [MOD 2^k-1]) :
    readsOne k y := by
  obtain ⟨p, hp, hh⟩ := hx
  exact ⟨p, hp, h.trans hh⟩

lemma bound {k r : ℕ} (hk : 2 ≤ k) (hr : r < k) : 2^r < 2^k - 1 := by
  obtain ⟨a, rfl⟩ : ∃ a, k = a+1 := ⟨k-1, by omega⟩
  have h := Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : r ≤ a)
  have h' := Nat.pow_lt_pow_right (by decide : 1 < 2) (by omega : 0 < a)
  rw [pow_succ]
  omega

lemma not_odd {k x : ℕ} (hk : 2 ≤ k) (hx : 1 < x) (ho : x%2=1)
    (hs : x < 2^k - 1) (hb : readsOne k x) : False := by
  obtain ⟨r, hr, h⟩ := hb
  have he := h.eq_of_lt_of_lt hs (bound hk hr)
  cases r with
  | zero => simp at he; omega
  | succ r => rw [pow_succ] at he; omega

lemma no_shift {k t a b p : ℕ} (_hk : 4*t+3 ≤ k) (hp : 0 < p)
    (h : 0 < a) (hb : b%2=1) (hw : a+b ≤ 2^(2*t))
    (hs : 2*t+p < k) (hr : readsOne k (a*2^p+b)) : False := by
  have h' : 1 ≤ 2^p := Nat.one_le_pow _ _ (by decide)
  have hw' : a*2^p+b ≤ 2^(2*t+p) := by
    rw [pow_add]
    refine le_trans ?_ (Nat.mul_le_mul_right _ hw)
    rw [add_mul]
    exact Nat.add_le_add_left (Nat.le_mul_of_pos_right b h') _
  have ha : a ≤ a*2^p := Nat.le_mul_of_pos_right _ h'
  apply not_odd (by omega : 2 ≤ k) (by omega : 1 < a*2^p+b) ?_
    (lt_of_le_of_lt hw' (bound (by omega) hs)) hr
  obtain ⟨i, rfl⟩ : ∃ i, p = i+1 := ⟨p-1, by omega⟩
  rw [pow_succ, ← mul_assoc]
  omega

lemma align {k t a b x : ℕ} (hk : 4*t+3 ≤ k) (ha : 1 < a) (hb : 0 < b)
    (hoa : a%2=1) (hob : b%2=1) (hw : a+b ≤ 2^(2*t))
    (hx : readsOne k x) (hy : readsOne k (a*x+b)) :
    x ≡ 1 [MOD 2^k-1] := by
  obtain ⟨p, hp, he⟩ := hx
  by_cases h0 : p = 0
  · simpa [h0] using he
  have hr := reads_congr hy ((he.symm.mul_left a).add (Nat.ModEq.refl b))
  exfalso
  by_cases h : 2*t+p < k
  · exact no_shift hk (by omega) (by omega : 0 < a) hob hw h hr
  have hm := rotate_mul hr (k-p)
  have hj : 2^(k-p) * (a * 2^p + b) ≡ b * 2^(k-p) + a [MOD 2^k-1] := by
    calc
      _ = b * 2^(k-p) + a * 2^(k-p+p) := by rw [pow_add]; ring
      _ ≡ b * 2^(k-p) + a * 1 [MOD 2^k-1] := by
        rw [Nat.sub_add_cancel hp.le]
        exact (Nat.ModEq.refl _).add ((wrap (by omega)).mul_left a)
      _ = _ := by simp
  exact no_shift hk (by omega) hb hoa (by omega) (by omega) (reads_congr hm hj.symm)

lemma odd_affine {x t : ℕ} (hx : x%2=1) (ht : 0 < t) :
    ∃ a b : ℕ, 2^t * T^[t] x = a*x+b ∧ 1 < a ∧ 0 < b ∧ a%2=1 ∧ b%2=1 ∧
                     a+b ≤ 2^(2*t) := by
  induction t with
  | zero => omega
  | succ t ih =>
    by_cases h0 : t = 0
    · subst t
      refine ⟨3, 1, ?_, by decide, by decide, by decide, by decide, by decide⟩
      change 2 * T x = 3*x+1
      unfold T
      split <;> omega
    obtain ⟨a,b,he,ha,hb,hoa,hob,hw⟩ := ih (by omega)
    have hw' : 2^(2*(t+1)) = 2^(2*t)*4 := by rw [mul_add, pow_add]; ring
    have hpow : 2^t ≤ 2^(2*t) := Nat.pow_le_pow_right (by decide) (by omega)
    have hp : 2^t%2=0 := by
      obtain ⟨j,rfl⟩ : ∃ j, t = j+1 := ⟨t-1, by omega⟩
      rw [pow_succ]; omega
    rw [Function.iterate_succ_apply', pow_succ, mul_assoc, hw']
    generalize T^[t] x = y at *
    by_cases hy : y%2=0
    · refine ⟨a,b,?_, ha,hb,hoa,hob,by omega⟩
      rwa [show 2 * T y = y by simp only [T, hy, ↓reduceIte]; omega]
    · have hpos : 0 < 3*b+2^t := by positivity
      have h1 : 1 < 3*a := by omega
      have h2 : 3*a%2=1 := by omega
      have h3 : (3*b+2^t)%2=1 := by omega
      have h4 : 3*a+(3*b+2^t) ≤ 2^(2*t)*4 := by omega
      refine ⟨3*a,3*b+2^t,?_,h1,hpos,h2,h3,h4⟩
      rw [show 2 * T y = 3*y+1 by simp only [T, ite_eq_right hy]; omega]
      calc
        _ = 3 * (2^t * y) + 2^t := by ring
        _ = _ := by rw [he]; ring

theorem nearby {x t k : ℕ} (hx : x%2=1) (ht : 0 < t) (hk : 4*t+3 ≤ k)
    (h1 : readsOne k x) (h2 : readsOne k (T^[t] x)) :
    x ≡ 1 [MOD 2^k-1] := by
  obtain ⟨a,b,he,ha,hb,hoa,hob,hw⟩ := odd_affine hx ht
  have hr := rotate_mul h2 t
  rw [he] at hr
  exact align hk ha hb hoa hob hw h1 hr

#print axioms nearby
end ShortTrace
