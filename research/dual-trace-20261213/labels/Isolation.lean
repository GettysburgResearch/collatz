import Std

/-! Signed first visits, written with positive magnitudes.
The transformation in TRANSFORM.md is over F₂.  This file checks
the arithmetic that isolates a single term before any field operation. -/

namespace Collatz.Isolation

inductive Tree : Nat → Nat → Prop
| root : Tree 0 1
| even {j y : Nat} : Tree j y → Tree (j+1) (2*y)
| odd {j y : Nat} : 0 < y → Tree j (3*y+1) → Tree j (2*y+1)

theorem size {j m : Nat} (h : Tree j m) :
    0 < m ∧ m ≤ 2^j ∧ (m = 1 → j = 0) := by
  induction h with
  | root => simp
  | even h ih => rw [Nat.pow_succ]; omega
  | odd hy h ih => omega

theorem unique {j m k : Nat} (h : Tree j m) (g : Tree k m) : j = k := by
  induction h generalizing k with
  | root => exact ((size g).2.2 rfl).symm
  | @even j y h ih =>
    have step : ∀ a, Tree k a → a = 2*y → j+1 = k := by
      intro a ha
      cases ha with
      | root => omega
      | @even l z hz =>
        intro eq
        have : z=y := by omega
        subst z
        rw [ih hz]
      | odd h1 h2 => omega
    exact step _ g rfl
  | @odd j y hy h ih =>
    have step : ∀ a, Tree k a → a = 2*y+1 → j = k := by
      intro a ha
      cases ha with
      | root => omega
      | even hz => omega
      | @odd l z h1 h2 =>
        intro eq
        have : z=y := by omega
        subst z
        exact ih h2
    exact step _ g rfl

theorem shift {j y : Nat} (h : Tree j (2*y+1)) :
    Tree j (3*y+1) := by
  have step : ∀ a, Tree j a → a = 2*y+1 → Tree j (3*y+1) := by
    intro a ha
    cases ha with
    | root =>
      intro eq
      have : y=0 := by omega
      subst y
      exact Tree.root
    | even hz => omega
    | @odd l z h1 h2 =>
      intro eq
      have : z=y := by omega
      subst z
      exact h2
  exact step _ h rfl

theorem oddBlock {j J b : Nat} (h : Tree j (2^J*b+1)) :
    Tree j (3^J*b+1) := by
  induction J generalizing b with
  | zero => simpa using h
  | succ J ih =>
    rw [Nat.pow_succ',Nat.mul_assoc] at h
    have h' := shift h
    rw [show 3*(2^J*b) = 2^J*(3*b) by ac_rfl] at h'
    rw [Nat.pow_succ,Nat.mul_assoc]
    exact ih h'

structure Term (n j m d : Nat) : Prop where
  level : 0 < j
  tree : Tree j m
  index : 2 ≤ d
  eqn : n + m = 2^j*d + 1

theorem below {n j m d : Nat} (h : Term n j m d) : 2^j < n := by
  have h₁ := (size h.tree).2.1
  have h₂ := Nat.mul_le_mul_left (2^j) h.index
  have := h.eqn
  omega

theorem lift {n j m d J : Nat} (h : Term n j m d) (hJ : 2^J ∣ n) :
    J < j ∧ ∃ b : Nat, 0 < b ∧ m = 2^J*b + 1 ∧ 3^J*b+1 ≤ 2^j := by
  obtain ⟨hm,hb,hr⟩ := size h.tree
  have hj := h.level
  have eq := h.eqn
  have div : ∀ r : Nat, r ≤ J → r ≤ j → 2^r ∣ (m-1) := by
    intro r hrJ hrj
    have dn := Nat.dvd_trans (Nat.pow_dvd_pow 2 hrJ) hJ
    have ds := Nat.dvd_trans (Nat.pow_dvd_pow 2 hrj) (Nat.dvd_mul_right (2^j) d)
    have dd := Nat.dvd_sub ds dn
    rw [show 2^j*d - n = m-1 by omega] at dd
    exact dd
  have low : J < j := by
    apply Classical.byContradiction
    intro hc
    have := Nat.le_of_dvd (show 0 < m-1 by omega) (div j (by omega) (by omega))
    omega
  obtain ⟨b,eb⟩ := div J (by omega) (by omega)
  have hpos : 0 < b := by
    apply Classical.byContradiction
    intro hc
    rw [show b = 0 by omega, Nat.mul_zero] at eb
    omega
  have me : m = 2^J*b + 1 := by omega
  have t := h.tree
  rw [me] at t
  exact ⟨low,b,hpos,me,(size (oddBlock t)).2.1⟩

theorem quiet {n j m d J : Nat} (h : Term n j m d) (hJ : 2^J ∣ n) :
    3^J < n := by
  obtain ⟨_,b,hb,_,hle⟩ := lift h hJ
  have := Nat.mul_le_mul_left (3^J) (show 1 ≤ b by omega)
  have := below h
  omega

private theorem gap {n j m d k u v : Nat} (h : Term n j m d)
    (g : Term n k u v) (hj : j < k) : 2^j ≤ u-m := by
  have de := h.eqn
  have ve := g.eqn
  have ⟨hm,sm,_⟩ := size h.tree
  have hu := (size g.tree).1
  have diff : m ≠ u := by
    intro hmu
    subst u
    have := unique h.tree g.tree
    omega
  have d1 := Nat.dvd_mul_right (2^j) d
  have d2 := Nat.dvd_trans (Nat.pow_dvd_pow 2 (Nat.le_of_lt hj))
    (Nat.dvd_mul_right (2^k) v)
  by_cases lo : u < m
  · have dd := Nat.dvd_sub d1 d2
    have := Nat.le_of_dvd (show 0 < 2^j*d-2^k*v by omega) dd
    omega
  have dd := Nat.dvd_sub d2 d1
  have := Nat.le_of_dvd (show 0 < 2^k*v-2^j*d by omega) dd
  omega

theorem isolation {n j m d k u v J : Nat} (h : Term n j m d)
    (g : Term n k u v) (hJ : 2^J ∣ n) (small : 2^J*d ≤ 3^J) : k ≤ j := by
  apply Classical.byContradiction
  intro hc
  have g1 := gap h g (by omega)
  obtain ⟨_,b,_,eb,sb⟩ := lift g hJ
  have hm := (size h.tree).1
  have g2 : 2^j ≤ 2^J*b := by omega
  have gn := below g
  have hn : n ≤ 2^j*d := by have := h.eqn; omega
  have g3 := Nat.mul_le_mul_right d g2
  rw [show 2^J*b*d = 2^J*d*b by ac_rfl] at g3
  have := Nat.mul_le_mul_right b small
  omega

theorem sameGrade {n j m d u v : Nat}
    (h : Term n j m d) (g : Term n j u v) : m = u ∧ d = v := by
  have ⟨hm,sm,_⟩ := size h.tree
  have ⟨hu,su,_⟩ := size g.tree
  have e := h.eqn
  have e' := g.eqn
  have hdv : d = v := by
    rcases Nat.lt_trichotomy d v with h'|h'|h'
    · have := Nat.mul_le_mul_left (2^j) (show d+1 ≤ v by omega)
      rw [Nat.mul_add,Nat.mul_one] at this
      omega
    · exact h'
    · have := Nat.mul_le_mul_left (2^j) (show v+1 ≤ d by omega)
      rw [Nat.mul_add,Nat.mul_one] at this
      omega
  subst v
  omega

end Collatz.Isolation

#print axioms Collatz.Isolation.quiet
#print axioms Collatz.Isolation.isolation
#print axioms Collatz.Isolation.sameGrade
