import Samples

/-!
Simultaneous approximation for the exceptional dates in SAMPLES.md.
All estimates are integer inequalities. We use N = 2^20 s, s = 2^(20 j),
at most j exceptions, and round the sampling period to a multiple of 64.
-/

namespace Horizon.Lattice

open Finset

def C : ℕ := 2^20

def bucket {s : ℕ} (pos : 0 < s) (u : ℕ) : Fin 64 :=
  ⟨64 * (u % s) / s, (Nat.div_lt_iff_lt_mul pos).mpr
    (Nat.mul_lt_mul_of_pos_left (Nat.mod_lt u pos) (by decide))⟩

theorem bucket_close {u v s : ℕ} {pos : 0 < s}
    (same : bucket pos u = bucket pos v) :
    64 * (u % s) ≤ 64 * (v % s) + s := by
  have eq := congrArg Fin.val same
  change 64 * (u % s) / s = 64 * (v % s) / s at eq
  have lt := Nat.lt_mul_div_succ (64 * (u % s)) pos
  rw [eq, Nat.mul_succ] at lt
  exact lt.le.trans (Nat.add_le_add_right (Nat.mul_div_le _ _) s)

theorem simultaneous {s : ℕ} (pos : 0 < s) (S : Finset ℕ) :
    ∃ a : ℕ, 0 < a ∧ a ≤ 64^S.card ∧
      ∀ t ∈ S, ∃ r : ℕ, 64 * (a*t) ≤ 64 * (s*r) + s ∧
                         64 * (s*r) ≤ 64 * (a*t) + s := by
  let f : Fin (64^S.card+1) → (↥S → Fin 64) :=
    fun i t => bucket pos (i.val * t.val)
  obtain ⟨u,v,ne,eq⟩ := Fintype.exists_ne_map_eq_of_card_lt f (by simp)
  have ordered : ∃ p q : Fin (64^S.card+1), q.val < p.val ∧ f p = f q := by
    by_cases h : v.val < u.val
    · exact ⟨u,v,h,eq⟩
    exact ⟨v,u,by omega,eq.symm⟩
  obtain ⟨p,q,lt,same⟩ := ordered
  refine ⟨p.val-q.val, by omega, by omega, ?_⟩
  intro t ht
  have hit : bucket pos (p.val*t) = bucket pos (q.val*t) :=
    congrFun same ⟨t,ht⟩
  have left := bucket_close hit
  have right := bucket_close hit.symm
  refine ⟨p.val*t/s-q.val*t/s, ?_⟩
  have pq := Nat.mul_le_mul_right t lt.le
  have quot := Nat.div_le_div_right pq (c := s)
  have qmul := Nat.mul_le_mul_left s quot
  have d1 := Nat.div_add_mod (p.val*t) s
  have d2 := Nat.div_add_mod (q.val*t) s
  rw [Nat.sub_mul, Nat.mul_sub s]
  omega

theorem round {s a h t r : ℕ} (sp : 0 < s) (ap : 0 < a)
    (low : 64 * a * h ≤ s) (high : s < 64 * a * (h+1))
    (big : 64 * (a*C+1) + 1 ≤ h) (tt : t ≤ C*s)
    (left : 64 * (a*t) ≤ 64 * (s*r) + s)
    (right : 64 * (s*r) ≤ 64 * (a*t) + s) :
    t ≤ 64*h*r + 2*h ∧ 64*h*r ≤ t + 2*h := by
  have rr : r ≤ a*C+1 := by
    apply Nat.le_of_mul_le_mul_left _ sp
    nlinarith [Nat.mul_le_mul_left a tt]
  have rh : 64*r+1 ≤ h := by omega
  constructor
  · apply Nat.le_of_mul_le_mul_left _ ap
    linarith [Nat.mul_le_mul_right r high.le, Nat.mul_le_mul_left a rh]
  · apply Nat.le_of_mul_le_mul_left _ ap
    have hh : 1 ≤ h := by omega
    linarith [Nat.mul_le_mul_right r low, Nat.mul_le_mul_left a hh]

theorem outside {h t r : ℕ} (_hp : 0 < h)
    (left : t ≤ 64*h*r + 2*h) (right : 64*h*r ≤ t + 2*h) (j : ℕ) :
    ¬ (64*h*j + 3*h ≤ t ∧ t < 64*h*j + 62*h) := by
  rintro ⟨lo,hi⟩
  by_cases le : r ≤ j
  · have := Nat.mul_le_mul_left (64*h) le
    omega
  have := Nat.mul_le_mul_left (64*h) (show j+1 ≤ r by omega)
  rw [Nat.mul_succ] at this
  omega

theorem room {j a : ℕ} (jp : 10 ≤ j) (small : a ≤ 64^j) :
    64 * (a*C+1) + 1 ≤ 2^(7*j+40) ∧
                  64 * a * 2^(7*j+40) ≤ 2^(20*j) := by
  have le : a ≤ 2^(6*j) := by rw [pow_mul]; exact small
  constructor
  · have pp : 1 ≤ 2^(6*j) := Nat.one_le_pow _ _ (by decide)
    have p : (2 : ℕ)^(6*j+27) ≤ 2^(7*j+40) :=
      Nat.pow_le_pow_right (by decide) (by omega)
    rw [pow_add] at p
    unfold C
    omega
  · apply le_trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left 64 le))
    rw [show (64 : ℕ) = 2^6 by decide, ← pow_add, ← pow_add]
    exact Nat.pow_le_pow_right (by decide) (by omega)

theorem avoid {s j : ℕ} (S : Finset ℕ) (jp : 10 ≤ j)
    (size : s = 2^(20*j)) (inRange : ∀ t ∈ S, t ≤ C*s) (few : S.card ≤ j) :
    ∃ a h : ℕ, 0 < a ∧ j+2 ≤ h ∧ 128*a ≤ h ∧
      64 * a * h ≤ s ∧ s < 64 * a * (h+1) ∧
      ∀ t ∈ S, ∀ i : ℕ, ¬ (64*h*i + 3*h ≤ t ∧ t < 64*h*i + 62*h) := by
  have sp : 0 < s := by rw [size]; positivity
  obtain ⟨a,ap,as_,all⟩ := simultaneous sp S
  have small := as_.trans (Nat.pow_le_pow_right (by decide) few)
  obtain ⟨large,le⟩ := room jp small
  let h := s/(64*a)
  have p : 0 < 64*a := by positivity
  have hl : 2^(7*j+40) ≤ h := by
    apply (Nat.le_div_iff_mul_le p).mpr
    rw [mul_comm (2^(7*j+40)) (64*a)]
    exact le.trans (le_of_eq size.symm)
  have bound := large.trans hl
  have hp : j+2 ≤ h := by
    have := Nat.lt_two_pow_self (n := 7*j+40)
    omega
  have low := Nat.mul_div_le s (64*a)
  have high := Nat.lt_mul_div_succ s p
  refine ⟨a,h,ap,hp,?_,low,high,?_⟩
  · unfold C at bound
    omega
  intro t ht i
  obtain ⟨r,aa,bb⟩ := all t ht
  have value := round sp ap low high bound (inRange t ht) aa bb
  exact outside (by omega : 0 < h) value.1 value.2 i

end Horizon.Lattice
