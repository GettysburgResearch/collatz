import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Exact finite separation in FIVE.md. Both charge columns and slack
columns are included. The algebraic geometry, the restrictions on
prime orders and the reduction to this finite cone are written inputs.
-/

namespace Collatz.Five

structure V where
  a : Int
  b : Int
  c : Int
  d : Int
  e : Int

def zero : V := ⟨0,0,0,0,0⟩
def V.total (u : V) := u.a + u.b + u.c + u.d + u.e
def V.dot (u v : V) := u.a*v.a + u.b*v.b + u.c*v.c + u.d*v.d + u.e*v.e
def V.atIndex (u : V) : Nat → Int
  | 0 => u.a
  | 1 => u.b
  | 2 => u.c
  | 3 => u.d
  | _ => u.e

def V.first (u : V) : Nat :=
  if u.a ≠ 0 then 0 else if u.b ≠ 0 then 1 else
  if u.c ≠ 0 then 2 else if u.d ≠ 0 then 3 else 4

def V.last (u : V) : Nat :=
  if u.e ≠ 0 then 4 else if u.d ≠ 0 then 3 else
  if u.c ≠ 0 then 2 else if u.b ≠ 0 then 1 else 0

def V.balance (u v : V) : V :=
  let m := u.total
  let n := v.total
  ⟨n*u.a-m*v.a, n*u.b-m*v.b, n*u.c-m*v.c, n*u.d-m*v.d, n*u.e-m*v.e⟩

def V.absv (u : V) : V := ⟨|u.a|, |u.b|, |u.c|, |u.d|, |u.e|⟩
def V.small (u : V) : Bool :=
  |u.a| ≤ 1 && |u.b| ≤ 1 && |u.c| ≤ 1 && |u.d| ≤ 1 && |u.e| ≤ 1

inductive Row where
  | gcd (i j : Nat)
  | excess (i j : Nat)
  | monomial (u v : V) (gain : Bool)

def Row.admissible : Row → Bool
  | .gcd i j | .excess i j => i < j && j < 5
  | .monomial u v gain =>
    u.small && v.small && u.absv.total > 0 &&
    (if v.absv.total = 0 then !gain || u.total == 0 else
      let c := u.balance v
      u.first < v.first && u.absv.dot v.absv == 0 &&
      (u.total != 0 || v.total != 0) &&
      (c.atIndex c.first % 2 == 1 ||
        (c.a == 2 && c.b == -1 && c.c == -1 && c.d == -1 && c.e == 1)))

abbrev Col := V × V

def Row.eval (x : Col) : Row → Int
  | .gcd i j =>
      let a := x.1.atIndex i
      let b := x.1.atIndex j
      100 * (min a b - b + a) + x.2.atIndex i - x.2.atIndex j
  | .excess i j =>
      let a := x.1.atIndex i
      let b := x.1.atIndex j
      100 * max (a+b-1) 0 - 37*b + x.2.atIndex i
  | .monomial u v gain =>
      let k := fun i => 63*x.1.atIndex i + x.2.atIndex i
      let single := v.absv.total == 0
      let c := if single then u else u.balance v
      k u.first + (if single then 0 else k v.first) -
      (if x.1.dot u == 0 && x.1.dot v == 0 then 0 else 100) +
      (if gain then 37*x.1.atIndex c.first - x.2.atIndex c.last else 0)

def allow (s a : V) : Bool :=
  let n := a.total
  let m := s.dot a
  if n = 2 then a.dot a == 2 && (a.e == 0 || m == 1) && m != 2
  else n ≥ 3 && (a.e == 0 || m == 0) && (n != 3 || (m != 3 && a.e != 3))

def simplex : List V :=
  (List.range 8).flatMap fun a =>
  (List.range (8-a)).flatMap fun b =>
  (List.range (8-a-b)).flatMap fun c =>
  (List.range (8-a-b-c)).flatMap fun d =>
  (List.range (8-a-b-c-d)).map fun (e : Nat) => ⟨a,b,c,d,e⟩

def basis : List V :=
  [⟨1,0,0,0,0⟩,⟨0,1,0,0,0⟩,⟨0,0,1,0,0⟩,⟨0,0,0,1,0⟩,⟨0,0,0,0,1⟩]

def columns (s : V) : List Col :=
  (basis.map fun t => (zero,t)) ++ ((simplex.filter (allow s)).map fun a => (a,zero))

abbrev Cert := List (Nat × Row)

def score (x : Col) : Cert → Int
  | [] => 0
  | (w,r)::rs => (w:Int) * r.eval x + score x rs

def weight : Cert → Nat
  | [] => 0
  | (w,_)::rs => w + weight rs

def valid (s : V) (rs : Cert) : Bool :=
  weight rs ≤ 2100 && rs.all (fun r => r.2.admissible) &&
  (columns s).all (fun a => score a rs > 0)

set_option maxRecDepth 20000
set_option maxHeartbeats 180000000

def S12 : V := ⟨0,1,1,0,0⟩

def rows12 : Cert :=
  [(193, .excess 0 3),
   (29, .excess 1 3),
   (60, .excess 2 3),
   (341, .excess 2 4),
   (89, .gcd 3 4),
   (249, .excess 3 4),
   (171, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (59, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ true),
   (228, .monomial ⟨0,1,0,0,0⟩ ⟨0,0,0,0,1⟩ false),
   (177, .monomial ⟨1,-1,-1,0,1⟩ ⟨0,0,0,1,0⟩ false),
   (172, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,-1,-1⟩ false),
   (201, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,-1,-1⟩ true),
   (88, .monomial ⟨1,1,-1,-1,0⟩ ⟨0,0,0,0,1⟩ true)]

theorem valid12 : valid S12 rows12 = true := by decide +kernel

def S13 : V := ⟨0,1,0,1,0⟩

def rows13 : Cert :=
  [(206, .excess 0 2),
   (224, .excess 1 4),
   (62, .excess 2 3),
   (41, .excess 2 4),
   (113, .gcd 3 4),
   (304, .excess 3 4),
   (189, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (178, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ true),
   (179, .monomial ⟨1,-1,0,-1,1⟩ ⟨0,0,1,0,0⟩ false),
   (89, .monomial ⟨1,-1,0,0,0⟩ ⟨0,0,0,0,1⟩ true),
   (2, .monomial ⟨1,-1,1,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (31, .monomial ⟨1,0,-1,0,0⟩ ⟨0,0,0,1,0⟩ true),
   (6, .monomial ⟨1,0,-1,0,0⟩ ⟨0,1,0,1,-1⟩ true),
   (89, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,-1,1,-1⟩ true)]

theorem valid13 : valid S13 rows13 = true := by decide +kernel

def S23 : V := ⟨0,0,1,1,0⟩

def rows23 : Cert :=
  [(136, .excess 2 4),
   (2, .gcd 3 4),
   (194, .excess 3 4),
   (62, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (38, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ true),
   (6, .monomial ⟨0,1,0,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (117, .monomial ⟨1,0,-1,-1,1⟩ ⟨0,1,0,0,0⟩ false),
   (31, .monomial ⟨1,0,-1,0,0⟩ ⟨0,0,0,0,1⟩ true),
   (52, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,-1,-1,1⟩ false),
   (66, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,-1,-1,1⟩ true),
   (59, .monomial ⟨1,1,0,-1,0⟩ ⟨0,0,0,0,1⟩ false)]

theorem valid23 : valid S23 rows23 = true := by decide +kernel

def S123 : V := ⟨0,1,1,1,0⟩

def rows123 : Cert :=
  [(8, .excess 0 3),
   (67, .excess 2 4),
   (96, .excess 3 4),
   (32, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (8, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ true),
   (1, .monomial ⟨0,1,0,0,0⟩ ⟨0,0,0,0,1⟩ false),
   (26, .monomial ⟨1,-1,-1,-1,1⟩ ⟨0,0,0,0,0⟩ false),
   (23, .monomial ⟨1,-1,-1,0,1⟩ ⟨0,0,0,1,0⟩ false),
   (39, .monomial ⟨1,-1,0,-1,1⟩ ⟨0,0,1,0,0⟩ false),
   (6, .monomial ⟨1,0,-1,-1,1⟩ ⟨0,1,0,0,0⟩ false),
   (13, .monomial ⟨1,0,0,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (124, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,1,-1⟩ false),
   (10, .monomial ⟨1,1,-1,-1,0⟩ ⟨0,0,0,0,1⟩ true)]

theorem valid123 : valid S123 rows123 = true := by decide +kernel

def S01 : V := ⟨1,1,0,0,0⟩

def rows01 : Cert :=
  [(4, .gcd 1 2),
   (2, .excess 1 3),
   (52, .excess 1 4),
   (10, .gcd 2 3),
   (82, .excess 2 3),
   (23, .excess 2 4),
   (8, .gcd 3 4),
   (26, .excess 3 4),
   (24, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,1,0⟩ true),
   (26, .monomial ⟨0,1,1,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (18, .monomial ⟨1,1,-1,-1,0⟩ ⟨0,0,0,0,1⟩ false),
   (20, .monomial ⟨1,1,-1,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (36, .monomial ⟨1,1,-1,0,-1⟩ ⟨0,0,0,1,0⟩ false),
   (10, .monomial ⟨1,1,0,-1,-1⟩ ⟨0,0,1,0,0⟩ false),
   (34, .monomial ⟨1,1,1,-1,0⟩ ⟨0,0,0,0,1⟩ false)]

theorem valid01 : valid S01 rows01 = true := by decide +kernel

def S02 : V := ⟨1,0,1,0,0⟩

def rows02 : Cert :=
  [(354, .excess 1 3),
   (173, .gcd 2 3),
   (46, .excess 2 3),
   (263, .excess 2 4),
   (46, .gcd 3 4),
   (221, .excess 3 4),
   (32, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ true),
   (77, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,1,0⟩ true),
   (58, .monomial ⟨1,-1,1,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (144, .monomial ⟨1,-1,1,0,-1⟩ ⟨0,0,0,1,0⟩ false),
   (34, .monomial ⟨1,0,1,-1,-1⟩ ⟨0,1,0,0,0⟩ false),
   (211, .monomial ⟨1,1,1,-1,0⟩ ⟨0,0,0,0,1⟩ false),
   (55, .monomial ⟨1,1,1,-1,0⟩ ⟨0,0,0,0,1⟩ true)]

theorem valid02 : valid S02 rows02 = true := by decide +kernel

def S03 : V := ⟨1,0,0,1,0⟩

def rows03 : Cert :=
  [(3, .gcd 0 1),
   (75, .excess 1 2),
   (106, .excess 2 3),
   (5, .excess 2 4),
   (1, .gcd 3 4),
   (197, .excess 3 4),
   (14, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (53, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,1,0⟩ true),
   (12, .monomial ⟨0,1,0,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (15, .monomial ⟨0,1,0,-1,0⟩ ⟨0,0,1,0,0⟩ true),
   (4, .monomial ⟨0,1,1,-1,0⟩ ⟨0,0,0,0,1⟩ false),
   (82, .monomial ⟨1,-1,-1,1,0⟩ ⟨0,0,0,0,1⟩ true),
   (6, .monomial ⟨1,-1,0,0,0⟩ ⟨0,0,0,0,1⟩ true),
   (41, .monomial ⟨1,-1,0,1,-1⟩ ⟨0,0,1,0,0⟩ false),
   (11, .monomial ⟨1,0,0,0,0⟩ ⟨0,0,0,0,1⟩ false)]

theorem valid03 : valid S03 rows03 = true := by decide +kernel

def S012 : V := ⟨1,1,1,0,0⟩

def rows012 : Cert :=
  [(86, .gcd 1 2),
   (86, .excess 1 3),
   (86, .excess 1 4),
   (227, .excess 2 3),
   (338, .excess 2 4),
   (190, .excess 3 4),
   (112, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (193, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,-1,-1⟩ true),
   (257, .monomial ⟨1,1,1,-1,0⟩ ⟨0,0,0,0,1⟩ false),
   (257, .monomial ⟨1,1,1,0,-1⟩ ⟨0,0,0,1,0⟩ false),
   (112, .monomial ⟨1,1,1,0,-1⟩ ⟨0,0,0,1,0⟩ true)]

theorem valid012 : valid S012 rows012 = true := by decide +kernel

def S013 : V := ⟨1,1,0,1,0⟩

def rows013 : Cert :=
  [(70, .gcd 1 2),
   (23, .gcd 2 3),
   (117, .excess 2 3),
   (176, .excess 3 4),
   (6, .monomial ⟨0,0,0,1,0⟩ ⟨0,0,0,0,1⟩ false),
   (31, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (69, .monomial ⟨0,1,0,0,0⟩ ⟨0,0,0,0,1⟩ false),
   (13, .monomial ⟨1,-1,0,0,0⟩ ⟨0,0,0,0,1⟩ true),
   (1, .monomial ⟨1,0,-1,0,0⟩ ⟨0,1,0,1,-1⟩ true),
   (1, .monomial ⟨1,0,-1,1,-1⟩ ⟨0,1,0,0,0⟩ false),
   (7, .monomial ⟨1,1,-1,1,-1⟩ ⟨0,0,0,0,0⟩ false),
   (9, .monomial ⟨1,1,-1,1,0⟩ ⟨0,0,0,0,1⟩ false),
   (144, .monomial ⟨1,1,0,1,-1⟩ ⟨0,0,1,0,0⟩ false)]

theorem valid013 : valid S013 rows013 = true := by decide +kernel

def S023 : V := ⟨1,0,1,1,0⟩

def rows023 : Cert :=
  [(27, .excess 1 2),
   (45, .excess 1 3),
   (82, .excess 2 4),
   (109, .excess 3 4),
   (4, .monomial ⟨0,0,0,1,0⟩ ⟨0,0,0,0,1⟩ false),
   (23, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (11, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ true),
   (25, .monomial ⟨0,1,0,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (71, .monomial ⟨1,-1,1,1,-1⟩ ⟨0,0,0,0,0⟩ false),
   (3, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,-1,-1,1⟩ false),
   (80, .monomial ⟨1,0,1,1,-1⟩ ⟨0,1,0,0,0⟩ false),
   (1, .monomial ⟨1,1,-1,-1,0⟩ ⟨0,0,0,0,1⟩ true)]

theorem valid023 : valid S023 rows023 = true := by decide +kernel

def S0123 : V := ⟨1,1,1,1,0⟩

def rows0123 : Cert :=
  [(99, .excess 1 2),
   (13, .gcd 2 3),
   (13, .excess 2 4),
   (164, .excess 3 4),
   (125, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ true),
   (3, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ true),
   (177, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,1,-1⟩ false),
   (102, .monomial ⟨1,1,1,0,-1⟩ ⟨0,0,0,1,0⟩ false),
   (184, .monomial ⟨1,1,1,1,-1⟩ ⟨0,0,0,0,0⟩ false)]

theorem valid0123 : valid S0123 rows0123 = true := by decide +kernel

def integral (μ : Col → ℝ) (f : Col → Int) : List Col → ℝ
  | [] => 0
  | x::xs => μ x * f x + integral μ f xs

theorem expand (μ : Col → ℝ) (n : Nat) (r : Row) (rs : Cert) (xs : List Col) :
    integral μ (fun x => score x ((n,r)::rs)) xs =
      n * integral μ (fun x => r.eval x) xs +
        integral μ (fun x => score x rs) xs := by
  induction xs with
  | nil => simp [integral]
  | cons y ys ih =>
    rw [integral, ih, integral, integral]
    rw [score]
    push_cast
    ring

def feasible (s : V) (μ : Col → ℝ) (e : ℝ) : Prop :=
  0 ≤ e ∧ e ≤ 1/10000000 ∧
  (∀ x ∈ columns s, 0 ≤ μ x) ∧
  ((1-3*e)/7 ≤ integral μ (fun _ => 1) (columns s)) ∧
  (∀ r : Row, r.admissible = true →
    integral μ (fun x => r.eval x) (columns s) ≤ 300*e)

theorem upper {s : V} {μ : Col → ℝ} {e : ℝ} (hf : feasible s μ e)
    (rs : Cert) (ok : rs.all (fun r => r.2.admissible) = true) :
    integral μ (fun x => score x rs) (columns s) ≤ (weight rs : ℝ)*(300*e) := by
  induction rs with
  | nil =>
    rw [weight, Nat.cast_zero, zero_mul]
    change integral μ (fun _ => 0) (columns s) ≤ 0
    generalize columns s = l
    induction l with
    | nil => exact le_refl _
    | cons x xs h => simpa [integral] using h
  | cons x xs h =>
    rcases x with ⟨n,r⟩
    rw [List.all_cons, Bool.and_eq_true] at ok
    rw [expand, weight, Nat.cast_add, add_mul]
    exact add_le_add (mul_le_mul_of_nonneg_left
      (hf.2.2.2.2 r ok.1) (Nat.cast_nonneg n)) (h ok.2)

theorem lower {μ : Col → ℝ} (rs : Cert)
    (xs : List Col) (hm : ∀ x ∈ xs, 0 ≤ μ x)
    (ok : xs.all (fun x => score x rs > 0) = true) :
    integral μ (fun _ => 1) xs ≤ integral μ (fun x => score x rs) xs := by
  induction xs with
  | nil => exact le_refl _
  | cons x xs h =>
    rw [List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at ok
    rw [integral, integral]
    have hx : (1:Int) ≤ score x rs := by omega
    exact add_le_add
      (mul_le_mul_of_nonneg_left (Int.cast_le.mpr hx) (hm _ (by simp)))
      (h (fun y hy => hm y (List.mem_cons_of_mem x hy)) ok.2)

theorem impossible {s : V} {rs : Cert} (ok : valid s rs = true)
    (μ : Col → ℝ) (e : ℝ) : ¬ feasible s μ e := by
  intro hf
  rw [valid, Bool.and_eq_true, Bool.and_eq_true, decide_eq_true_eq] at ok
  have h₁ := upper hf rs ok.1.2
  have h₂ := lower rs _ hf.2.2.1 ok.2
  have h₃ : (weight rs : ℝ) ≤ 2100 := by exact_mod_cast ok.1.1
  have h₄ := mul_le_mul_of_nonneg_right h₃ (show 0 ≤ 300*e by linarith [hf.1])
  linarith only [h₁, h₂, h₄, hf.2.2.2.1, hf.2.1]

def casesList : List V := [S12, S13, S23, S123, S01, S02, S03, S012, S013, S023, S0123]

theorem exclusion {s : V} (hs : s ∈ casesList) (μ : Col → ℝ) (e : ℝ) :
    ¬ feasible s μ e := by
  simp only [casesList, List.mem_cons, List.not_mem_nil, or_false] at hs
  rcases hs with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact impossible valid12 μ e
  · exact impossible valid13 μ e
  · exact impossible valid23 μ e
  · exact impossible valid123 μ e
  · exact impossible valid01 μ e
  · exact impossible valid02 μ e
  · exact impossible valid03 μ e
  · exact impossible valid012 μ e
  · exact impossible valid013 μ e
  · exact impossible valid023 μ e
  · exact impossible valid0123 μ e
#print axioms exclusion
end Collatz.Five
