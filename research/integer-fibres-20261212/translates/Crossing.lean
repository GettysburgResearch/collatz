import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
Odd numerators on the positive rational lattices of denominator 3^k.
Each entry g in the list means a gap of g+1. A list of length j
starts at depth d+j and finishes at depth d.
-/

namespace Boreal.Crossing

def cost : List ℕ → ℕ
  | [] => 0
  | g::w => g+1 + cost w

def mark (d : ℕ) : List ℕ → ℕ
  | [] => 0
  | g::w => 3^(d+w.length) + 2^(g+1) * mark d w

def chain (d : ℕ) : List ℕ → ℕ → ℕ → Prop
  | [], m, n => m = n ∧ n % 2 = 1
  | g::w, m, n => m % 2 = 1 ∧ ∃ u, m + 3^(d+w.length) = 2^(g+1)*u ∧ chain d w u n

lemma three_odd (k : ℕ) : (3^k) % 2 = 1 := by
  induction k with
  | zero => decide
  | succ k ih => rw [pow_succ, Nat.mul_mod, ih]

lemma first_odd {d m n : ℕ} {w : List ℕ} (h : chain d w m n) : m % 2 = 1 := by
  cases w with
  | nil => exact (show m = n ∧ n % 2 = 1 from h).1.symm ▸
      (show m = n ∧ n % 2 = 1 from h).2
  | cons g w => exact h.1

theorem chain_iff (d : ℕ) (w : List ℕ) (m n : ℕ) :
    chain d w m n ↔ m + mark d w = 2^(cost w)*n ∧ n % 2 = 1 := by
  induction w generalizing m with
  | nil => simp [chain,cost,mark]
  | cons g w ih =>
    simp only [chain, cost, mark, pow_add 2 (g+1) (cost w), mul_assoc]
    constructor
    · rintro ⟨_,u,hm,hc⟩
      obtain ⟨hu,hn⟩ := (ih u).mp hc
      exact ⟨by rw [← add_assoc, hm, ← Nat.left_distrib, hu], hn⟩
    · rintro ⟨hm,hn⟩
      rw [← add_assoc] at hm
      have hpos : 0 < 3^(d+w.length) := by positivity
      have hgt : mark d w < 2^(cost w)*n := by
        apply Nat.lt_of_mul_lt_mul_left (a:=2^(g+1))
        omega
      obtain ⟨u,hu⟩ := Nat.exists_eq_add_of_le hgt.le
      rw [hu, Nat.left_distrib] at hm
      have hstep : m + 3^(d+w.length) = 2^(g+1)*u := by omega
      refine ⟨?_,u,hstep,(ih u).mpr ⟨by omega,hn⟩⟩
      have := three_odd (d+w.length)
      rw [pow_succ, show 2^g*2*u = 2*(2^g*u) by ring] at hstep
      omega

theorem prefix_congruence (d : ℕ) (w : List ℕ) (m : ℕ) :
    (∃ n, chain d w m n) ↔
        (m + mark d w) % (2^(cost w+1)) = 2^(cost w) := by
  simp only [chain_iff, pow_succ]
  have hp : 0 < 2^(cost w) := by positivity
  constructor
  · rintro ⟨n,hm,hn⟩
    rw [hm, Nat.mul_mod_mul_left, hn, mul_one]
  · intro hm
    let a := (m + mark d w) / (2^(cost w)*2)
    refine ⟨2*a+1, ?_, by omega⟩
    have hr : 2^(cost w) + 2^(cost w)*2*a = m + mark d w := by
      have h := Nat.mod_add_div (m + mark d w) (2^(cost w)*2)
      rw [hm] at h
      exact h
    rw [← hr]
    ring

theorem endpoint_interval (d : ℕ) (w : List ℕ) (M n : ℕ) :
    (∃ m, m ≤ M ∧ chain d w m n) ↔
       n % 2 = 1 ∧ mark d w < 2^(cost w)*n ∧ 2^(cost w)*n ≤ M + mark d w := by
  constructor
  · rintro ⟨m,hm,hc⟩
    have := first_odd hc
    obtain ⟨_,_⟩ := (chain_iff d w m n).mp hc
    omega
  · rintro ⟨_,_,_⟩
    exact ⟨2^(cost w)*n - mark d w, by omega, (chain_iff d w _ n).mpr (by omega)⟩

lemma odd_power_unique {g h u v : ℕ} (hu : u % 2 = 1) (hv : v % 2 = 1)
    (he : 2^g*u = 2^h*v) : g = h ∧ u = v := by
  have aux : ∀ a b x y : ℕ, x % 2 = 1 → 2^a*x = 2^b*y → b ≤ a := by
    intro a b x y hx hh
    by_contra! hab
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hab
    rw [hk, pow_add, pow_succ, mul_assoc, mul_assoc] at hh
    have hv' := Nat.eq_of_mul_eq_mul_left (show 0 < 2^a by positivity) hh
    omega
  have hgh := le_antisymm (aux h g v u hv he.symm) (aux g h u v hu he)
  subst h
  exact ⟨rfl, Nat.eq_of_mul_eq_mul_left (show 0 < 2^g by positivity) he⟩

theorem deterministic {w w' : List ℕ} {d m n n' : ℕ}
    (hlen : w.length = w'.length) (h : chain d w m n) (h' : chain d w' m n') :
    w = w' ∧ n = n' := by
  induction w generalizing w' m with
  | nil =>
    cases w' with
    | nil => simp only [chain] at h h'; exact ⟨rfl,h.1.symm.trans h'.1⟩
    | cons => simp at hlen
  | cons g w ih =>
    cases w' with
    | nil => simp at hlen
    | cons g' w' =>
      simp only [List.length_cons, Nat.succ.injEq] at hlen
      obtain ⟨_,u,hu,hc⟩ := h
      obtain ⟨_,u',hu',hc'⟩ := h'
      rw [hlen] at hu
      obtain ⟨hgg,huu⟩ := odd_power_unique (first_odd hc) (first_odd hc') (hu.symm.trans hu')
      subst u'
      obtain ⟨hww,hn⟩ := ih hlen hc hc'
      exact ⟨by rw [hww, Nat.succ.inj hgg], hn⟩

end Boreal.Crossing
