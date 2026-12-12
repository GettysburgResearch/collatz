import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
An unbounded-depth certificate consumer for §3 of LIFTS.md.
Coordinates z and both first carries are scaled by G.
The certificate uses all integral scaled differences, even when
the two excesses permit the stronger 3-adic test.
-/

namespace Centered.Suffix

def integral (x : ℚ) : Prop := ∃ a : ℤ, x = a

theorem integral.sub {x y : ℚ} (h : integral x) (g : integral y) :
    integral (x - y) := by
  obtain ⟨a, rfl⟩ := h
  obtain ⟨b, rfl⟩ := g
  exact ⟨a-b, by push_cast; rfl⟩

theorem integral.add {x y : ℚ} (h : integral x) (g : integral y) :
    integral (x + y) := by
  obtain ⟨a, rfl⟩ := h
  obtain ⟨b, rfl⟩ := g
  exact ⟨a+b, by push_cast; rfl⟩

theorem integral.mul {x y : ℚ} (h : integral x) (g : integral y) :
    integral (x * y) := by
  obtain ⟨a, rfl⟩ := h
  obtain ⟨b, rfl⟩ := g
  exact ⟨a*b, by push_cast; rfl⟩

theorem integral.pow81 (n : ℕ) : integral ((81:ℚ)^n) := by
  exact ⟨81^n, by push_cast; rfl⟩

theorem clear64 {x : ℚ} {n : ℕ} (h : integral (81^n * x))
    (g : integral (64*x)) : integral x := by
  induction n with
  | zero => simpa using h
  | succ n ih =>
    apply ih
    rw [pow_succ, mul_assoc] at h
    obtain ⟨a, ha⟩ := h
    obtain ⟨b, hb⟩ := (integral.pow81 n).mul g
    refine ⟨49*a-62*b, ?_⟩
    push_cast
    rw [← ha, ← hb]
    ring

structure Arm where
  t : ℤ
  a : ℚ

structure Row where
  left : Arm
  right : Arm

/-- The finite data use dG for D and 118G for B. Earlier than the tracked
range no row enumeration is needed. -/
structure System where
  L : ℤ
  level_nonneg : 0 ≤ L
  D : ℚ
  B : ℚ
  nonneg : 0 ≤ B
  dInt : integral D
  slots : ℤ → Row → Prop
  jump : ∀ {t p}, slots t p → t ≤ p.left.t + 2
  size : ∀ {t p}, slots t p → t ≤ 1 → p.left.t ≤ 1 →
    0 ≤ p.left.a ∧ p.left.a ≤ 17*B
  discrete : ∀ {t p}, slots t p → -L ≤ t →
    integral p.left.a ∧ integral p.right.a

variable (S : System)

/-- The integrality hypothesis at a node encodes the scaled carry
on the all-zero continuation. -/
inductive State : ℕ → ℤ → ℚ → Prop where
  | leaf : State 0 0 0
  | step {n t z x y} (p : Row) (slots : S.slots t p)
      (scale : integral (81^(n+1)*z))
      (h : 81*z = 64*x + p.left.a)
      (g : 81*z - S.D = 64*y + p.right.a)
      (l : State n p.left.t x) (r : State n p.right.t y) :
      State (n+1) t z

theorem State.scale {n t z} (h : State S n t z) : integral (81^n*z) := by
  cases h with
  | leaf => exact ⟨0, by norm_num⟩
  | step _ _ f _ _ _ _ => exact f

abbrev Table := ℤ → ℤ → ℚ → Prop

/-- The last input is 64 times the scaled difference. -/
def test (P : Table) (t r : ℤ) (I : ℚ) : Prop :=
  integral (I/64) ∧ (-S.L ≤ t → -S.L ≤ r → P t r (I/64))

def edge (P : Table) (t : ℤ) (p : Row) : Prop :=
  S.slots t p ∧ -S.L ≤ t ∧ t ≤ 3 ∧
  p.left.t ≤ 1 ∧ p.right.t ≤ 1 ∧
  test S P p.left.t p.right.t (S.D - p.left.a + p.right.a)

/-- All fields involve finite lists or bounded integers once slots, P
and the parameters have been fixed. -/
structure Closed (P : Table) : Prop where
  init : P 0 0 0
  upper : ∀ {t p}, edge S P t p → t ≤ 1
  insert : ∀ {t r p q δ}, edge S P t p → edge S P r q →
    integral δ → -S.B ≤ δ → δ ≤ S.B →
    test S P p.left.t q.left.t (81*δ - p.left.a + q.left.a) →
    test S P p.right.t q.right.t (81*δ - p.right.a + q.right.a) →
    test S P p.left.t q.right.t (81*δ - p.left.a + q.right.a + S.D) →
    test S P p.right.t q.left.t (81*δ - p.right.a + q.left.a - S.D) →
    P t r δ

structure Level (P : Table) (n : ℕ) : Prop where
  bound : ∀ {t x}, State S n t x → t ≤ 1 ∧ 0 ≤ x ∧ x ≤ S.B
  pair : ∀ {t r x y}, State S n t x → State S n r y →
    -S.L ≤ t → -S.L ≤ r → integral (x-y) → P t r (x-y)

variable {S} {P : Table} {n : ℕ}

theorem Level.compare (ih : Level S P n) {u v x y I}
    (sx : State S n u x) (sy : State S n v y)
    (hI : integral I) (he : I = 64*(x-y)) : test S P u v I := by
  have h := (sx.scale (S := S)).sub (sy.scale (S := S))
  rw [← mul_sub] at h
  rw [he] at hI
  have hxy := clear64 h hI
  unfold test
  rw [he, show 64*(x-y)/64 = x-y by ring]
  exact ⟨hxy, fun a b => ih.pair sx sy a b hxy⟩

theorem Level.accept (ih : Level S P n) {t : ℤ} {z x y : ℚ} {p : Row}
    (hp : S.slots t p) (ht : -S.L ≤ t)
    (h : 81*z = 64*x + p.left.a)
    (g : 81*z - S.D = 64*y + p.right.a)
    (l : State S n p.left.t x) (r : State S n p.right.t y) :
    edge S P t p := by
  have hu := (ih.bound l).1
  have hv := (ih.bound r).1
  have hstep := S.jump hp
  obtain ⟨ha, hb⟩ := S.discrete hp ht
  exact ⟨hp, ht, by omega, hu, hv, ih.compare l r
    ((S.dInt.sub ha).add hb) (by linarith)⟩

theorem levels (hc : Closed S P) (n : ℕ) : Level S P n := by
  induction n with
  | zero =>
    constructor
    · intro t x h
      cases h
      exact ⟨by decide, le_rfl, S.nonneg⟩
    · intro t r x y h g _ _ _
      cases h
      cases g
      simpa using hc.init
  | succ n ih =>
    have hb : ∀ {t z}, State S (n+1) t z → t ≤ 1 ∧ 0 ≤ z ∧ z ≤ S.B := by
      intro t z st
      cases st with
      | step p hp _ h g l r =>
        have ht : t ≤ 1 := by
          by_cases ge : -S.L ≤ t
          · exact hc.upper (ih.accept hp ge h g l r)
          · have hL := S.level_nonneg
            omega
        obtain ⟨hu, hx, hx'⟩ := ih.bound l
        obtain ⟨ha, ha'⟩ := S.size hp ht hu
        exact ⟨ht, by linarith, by linarith⟩
    refine ⟨hb, ?_⟩
    intro t r z w st sw ht hr hd
    obtain ⟨_, hz0, hz1⟩ := hb st
    obtain ⟨_, hw0, hw1⟩ := hb sw
    cases st with
    | step p hp _ h g l m =>
      cases sw with
      | step q hq _ h' g' l' m' =>
        obtain ⟨a, b⟩ := S.discrete hp ht
        obtain ⟨c, f⟩ := S.discrete hq hr
        have H := (show integral 81 from ⟨81, by norm_num⟩).mul hd
        exact hc.insert (ih.accept hp ht h g l m) (ih.accept hq hr h' g' l' m')
          hd (by linarith) (by linarith)
          (ih.compare l l' ((H.sub a).add c) (by linarith))
          (ih.compare m m' ((H.sub b).add f) (by linarith))
          (ih.compare l m' (((H.sub a).add f).add S.dInt) (by linarith))
          (ih.compare m l' (((H.sub b).add c).sub S.dInt) (by linarith))

theorem excess (hc : Closed S P) {t z} (s : State S n t z) : t ≤ 1 :=
  ((levels hc n).bound s).1

#print axioms excess

end Centered.Suffix
