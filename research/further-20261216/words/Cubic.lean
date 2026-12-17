import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Exact finite separation in CUBIC.md. Both charge columns and slack
columns are included. The algebraic geometry, the restrictions on
prime orders and the reduction to this finite cone are written inputs.
-/

namespace Collatz.Cubic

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
  | gcd (i j tag : Nat)
  | excess (i j tag : Nat)
  | monomial (u v : V) (tag : Nat)
  | clock (i : Nat)

/-- Flags 0 to 3 use the corresponding smallest successive gap, flag 4
uses the endpoints of the displayed pair and flag 5 omits the gain. -/
def Row.admissible (branch : Nat) : Row → Bool
  | .clock i => i < 4
  | .gcd i j l | .excess i j l => i < j && j < 5 && (l == 4 || (l < 4 && l == branch))
  | .monomial u v l =>
    (l == 5 || l == 4 || (l < 4 && l == branch)) &&
    u.small && v.small && u.absv.total > 0 &&
    (if v.absv.total = 0 then l == 5 || u.total == 0 else
      let c := u.balance v
      u.first < v.first && u.absv.dot v.absv == 0 &&
      (u.total != 0 || v.total != 0) &&
      (c.atIndex c.first % 2 == 1 ||
        (c.a == 2 && c.b == -1 && c.c == -1 && c.d == -1 && c.e == 1)))

abbrev Col := V × V

def gain (x : Col) (l i j : Nat) : Int :=
  if l = 4 then 37*x.1.atIndex i - x.2.atIndex j
  else if l = 5 then 0 else 37*x.1.atIndex l - x.2.atIndex (l+1)

def Row.eval (x : Col) : Row → Int
  | .clock i => x.2.atIndex i - x.2.atIndex (i+1)
  | .gcd i j l =>
      let a := x.1.atIndex i
      let b := x.1.atIndex j
      100 * (min a b - b) + 63*a + x.2.atIndex i + gain x l i j
  | .excess i j l =>
      let a := x.1.atIndex i
      let b := x.1.atIndex j
      100 * max (a+b-1) 0 - 37*(a+b) + x.2.atIndex i + x.2.atIndex j + gain x l i j
  | .monomial u v l =>
      let k := fun i => 63*x.1.atIndex i + x.2.atIndex i
      let single := v.absv.total == 0
      let c := if single then u else u.balance v
      k u.first + (if single then 0 else k v.first) -
      (if x.1.dot u == 0 && x.1.dot v == 0 then 0 else 100) + gain x l c.first c.last

def allow (s a : V) : Bool :=
  let n := a.total
  let m := s.dot a
  if n = 2 then a.dot a == 2 && (a.e == 0 || m == 1) && m != 2
  else n ≥ 3 && (a.e == 0 || m == 0)

def simplex : List V :=
  (List.range 6).flatMap fun a =>
  (List.range (6-a)).flatMap fun b =>
  (List.range (6-a-b)).flatMap fun c =>
  (List.range (6-a-b-c)).flatMap fun d =>
  (List.range (6-a-b-c-d)).map fun (e : Nat) => ⟨a,b,c,d,e⟩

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

def valid (branch : Nat) (s : V) (rs : Cert) : Bool :=
  weight rs ≤ 3700 && rs.all (fun r => r.2.admissible branch) &&
  (columns s).all (fun a => score a rs > 0)

set_option maxRecDepth 20000
set_option maxHeartbeats 180000000

def S12 : V := ⟨0,1,1,0,0⟩

def rows12 : Cert :=
  [(96, .excess 0 3 4),
   (44, .excess 2 3 4),
   (178, .excess 2 4 4),
   (44, .gcd 3 4 4),
   (125, .excess 3 4 4),
   (78, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (30, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (7, .monomial ⟨0,1,0,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (107, .monomial ⟨0,1,0,0,0⟩ ⟨0,0,0,0,1⟩ 5),
   (88, .monomial ⟨1,-1,-1,0,1⟩ ⟨0,0,0,1,0⟩ 5),
   (93, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,-1,-1⟩ 5),
   (93, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,-1,-1⟩ 4),
   (44, .monomial ⟨1,1,-1,-1,0⟩ ⟨0,0,0,0,1⟩ 4)]

theorem valid12 : valid 5 S12 rows12 = true := by decide +kernel

def S13 : V := ⟨0,1,0,1,0⟩

def rows13 : Cert :=
  [(206, .excess 0 2 4),
   (224, .excess 1 4 4),
   (62, .excess 2 3 4),
   (41, .excess 2 4 4),
   (113, .gcd 3 4 4),
   (304, .excess 3 4 4),
   (189, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (178, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (179, .monomial ⟨1,-1,0,-1,1⟩ ⟨0,0,1,0,0⟩ 5),
   (89, .monomial ⟨1,-1,0,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (2, .monomial ⟨1,-1,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (31, .monomial ⟨1,0,-1,0,0⟩ ⟨0,0,0,1,0⟩ 4),
   (6, .monomial ⟨1,0,-1,0,0⟩ ⟨0,1,0,1,-1⟩ 4),
   (89, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,-1,1,-1⟩ 4)]

theorem valid13 : valid 5 S13 rows13 = true := by decide +kernel

def S23 : V := ⟨0,0,1,1,0⟩

def rows23 : Cert :=
  [(103, .excess 0 1 4),
   (205, .excess 2 4 4),
   (66, .gcd 3 4 4),
   (139, .excess 3 4 4),
   (19, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (92, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (55, .monomial ⟨0,1,0,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (74, .monomial ⟨1,-1,0,0,0⟩ ⟨0,0,1,1,-1⟩ 4),
   (27, .monomial ⟨1,0,-1,-1,1⟩ ⟨0,1,0,0,0⟩ 5),
   (37, .monomial ⟨1,0,-1,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (15, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,-1,-1,1⟩ 5),
   (12, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,-1,-1,1⟩ 4),
   (3, .monomial ⟨1,1,-1,-1,0⟩ ⟨0,0,0,0,1⟩ 4)]

theorem valid23 : valid 5 S23 rows23 = true := by decide +kernel

def S01 : V := ⟨1,1,0,0,0⟩

def rows01 : Cert :=
  [(4, .gcd 1 2 4),
   (2, .excess 1 3 4),
   (52, .excess 1 4 4),
   (10, .gcd 2 3 4),
   (82, .excess 2 3 4),
   (23, .excess 2 4 4),
   (8, .gcd 3 4 4),
   (26, .excess 3 4 4),
   (24, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,1,0⟩ 4),
   (26, .monomial ⟨0,1,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (18, .monomial ⟨1,1,-1,-1,0⟩ ⟨0,0,0,0,1⟩ 5),
   (20, .monomial ⟨1,1,-1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (36, .monomial ⟨1,1,-1,0,-1⟩ ⟨0,0,0,1,0⟩ 5),
   (10, .monomial ⟨1,1,0,-1,-1⟩ ⟨0,0,1,0,0⟩ 5),
   (34, .monomial ⟨1,1,1,-1,0⟩ ⟨0,0,0,0,1⟩ 5)]

theorem valid01 : valid 5 S01 rows01 = true := by decide +kernel

def S02 : V := ⟨1,0,1,0,0⟩

def rows02 : Cert :=
  [(354, .excess 1 3 4),
   (173, .gcd 2 3 4),
   (46, .excess 2 3 4),
   (263, .excess 2 4 4),
   (46, .gcd 3 4 4),
   (221, .excess 3 4 4),
   (32, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (77, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,1,0⟩ 4),
   (58, .monomial ⟨1,-1,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (144, .monomial ⟨1,-1,1,0,-1⟩ ⟨0,0,0,1,0⟩ 5),
   (34, .monomial ⟨1,0,1,-1,-1⟩ ⟨0,1,0,0,0⟩ 5),
   (211, .monomial ⟨1,1,1,-1,0⟩ ⟨0,0,0,0,1⟩ 5),
   (55, .monomial ⟨1,1,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4)]

theorem valid02 : valid 5 S02 rows02 = true := by decide +kernel

def S03 : V := ⟨1,0,0,1,0⟩

def rows03 : Cert :=
  [(3, .gcd 0 1 4),
   (75, .excess 1 2 4),
   (106, .excess 2 3 4),
   (5, .excess 2 4 4),
   (1, .gcd 3 4 4),
   (197, .excess 3 4 4),
   (14, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (53, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,1,0⟩ 4),
   (12, .monomial ⟨0,1,0,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (15, .monomial ⟨0,1,0,-1,0⟩ ⟨0,0,1,0,0⟩ 4),
   (4, .monomial ⟨0,1,1,-1,0⟩ ⟨0,0,0,0,1⟩ 5),
   (82, .monomial ⟨1,-1,-1,1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (6, .monomial ⟨1,-1,0,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (41, .monomial ⟨1,-1,0,1,-1⟩ ⟨0,0,1,0,0⟩ 5),
   (11, .monomial ⟨1,0,0,0,0⟩ ⟨0,0,0,0,1⟩ 5)]

theorem valid03 : valid 5 S03 rows03 = true := by decide +kernel

def S012 : V := ⟨1,1,1,0,0⟩

def rows012 : Cert :=
  [(106, .gcd 1 2 4),
   (241, .excess 1 3 4),
   (241, .excess 1 4 4),
   (386, .excess 2 3 4),
   (539, .excess 2 4 4),
   (262, .excess 3 4 4),
   (154, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (241, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,-1,-1⟩ 4),
   (151, .monomial ⟨1,1,1,-1,0⟩ ⟨0,0,0,0,1⟩ 5),
   (239, .monomial ⟨1,1,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (543, .monomial ⟨1,1,1,0,-1⟩ ⟨0,0,0,1,0⟩ 5)]

theorem valid012 : valid 5 S012 rows012 = true := by decide +kernel

def S013 : V := ⟨1,1,0,1,0⟩

def rows013 : Cert :=
  [(245, .gcd 1 2 4),
   (148, .excess 1 2 4),
   (78, .excess 1 4 4),
   (549, .excess 2 3 4),
   (610, .excess 3 4 4),
   (142, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (62, .monomial ⟨0,1,0,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (151, .monomial ⟨1,-1,-1,1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (51, .monomial ⟨1,-1,0,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (35, .monomial ⟨1,0,-1,0,0⟩ ⟨0,1,0,1,-1⟩ 4),
   (89, .monomial ⟨1,1,0,1,-1⟩ ⟨0,0,1,0,0⟩ 5),
   (149, .monomial ⟨1,1,0,1,-1⟩ ⟨0,0,1,0,0⟩ 4)]

theorem valid013 : valid 5 S013 rows013 = true := by decide +kernel

def S023_0 : V := ⟨1,0,1,1,0⟩

def rows023_0 : Cert :=
  [(22, .clock 1),
   (1, .excess 0 4 0),
   (16, .excess 1 2 4),
   (20, .excess 1 3 4),
   (1, .gcd 2 3 4),
   (18, .excess 2 4 4),
   (21, .excess 2 4 0),
   (43, .excess 3 4 4),
   (10, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (4, .monomial ⟨1,-1,0,1,-1⟩ ⟨0,0,1,0,0⟩ 0),
   (11, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,-1,-1,1⟩ 0),
   (22, .monomial ⟨1,0,1,1,-1⟩ ⟨0,1,0,0,0⟩ 0)]

theorem valid023_0 : valid 0 S023_0 rows023_0 = true := by decide +kernel

def S023_1 : V := ⟨1,0,1,1,0⟩

def rows023_1 : Cert :=
  [(15, .clock 2),
   (24, .gcd 2 3 4),
   (45, .excess 2 3 4),
   (40, .excess 2 4 4),
   (138, .excess 2 4 1),
   (177, .excess 3 4 4),
   (10, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (20, .monomial ⟨0,1,0,0,0⟩ ⟨0,0,1,1,-1⟩ 4),
   (14, .monomial ⟨1,-1,0,0,0⟩ ⟨0,0,1,1,-1⟩ 4),
   (126, .monomial ⟨1,-1,0,1,-1⟩ ⟨0,0,1,0,0⟩ 1),
   (82, .monomial ⟨1,0,1,1,-1⟩ ⟨0,1,0,0,0⟩ 5),
   (40, .monomial ⟨1,0,1,1,-1⟩ ⟨0,1,0,0,0⟩ 1)]

theorem valid023_1 : valid 1 S023_1 rows023_1 = true := by decide +kernel

def S023_2 : V := ⟨1,0,1,1,0⟩

def rows023_2 : Cert :=
  [(133, .excess 1 3 4),
   (22, .excess 2 4 4),
   (219, .excess 3 4 4),
   (50, .excess 3 4 2),
   (70, .monomial ⟨0,0,1,0,0⟩ ⟨0,0,0,0,1⟩ 5),
   (45, .monomial ⟨0,0,1,0,0⟩ ⟨0,0,0,1,0⟩ 5),
   (36, .monomial ⟨0,1,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (90, .monomial ⟨1,-1,1,0,-1⟩ ⟨0,0,0,1,0⟩ 2),
   (8, .monomial ⟨1,0,-1,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (1, .monomial ⟨1,0,1,1,-1⟩ ⟨0,1,0,0,0⟩ 5),
   (136, .monomial ⟨1,0,1,1,-1⟩ ⟨0,1,0,0,0⟩ 2)]

theorem valid023_2 : valid 2 S023_2 rows023_2 = true := by decide +kernel

def S023_3 : V := ⟨1,0,1,1,0⟩

def rows023_3 : Cert :=
  [(44, .excess 0 4 3),
   (162, .excess 1 2 4),
   (247, .excess 1 3 4),
   (89, .gcd 2 3 4),
   (175, .excess 2 4 3),
   (363, .excess 3 4 4),
   (147, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (82, .monomial ⟨0,0,1,0,0⟩ ⟨0,0,0,0,1⟩ 5),
   (38, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (199, .monomial ⟨1,-1,1,1,-1⟩ ⟨0,0,0,0,0⟩ 5),
   (59, .monomial ⟨1,0,-1,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (198, .monomial ⟨1,0,1,1,-1⟩ ⟨0,1,0,0,0⟩ 3)]

theorem valid023_3 : valid 3 S023_3 rows023_3 = true := by decide +kernel

def S123_0 : V := ⟨0,1,1,1,0⟩

def rows123_0 : Cert :=
  [(51, .clock 1),
   (22, .excess 1 4 4),
   (65, .excess 1 4 0),
   (145, .excess 2 4 4),
   (17, .gcd 3 4 4),
   (185, .excess 3 4 4),
   (57, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (23, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (6, .monomial ⟨1,0,-1,-1,1⟩ ⟨0,1,0,0,0⟩ 0),
   (17, .monomial ⟨1,0,0,-1,0⟩ ⟨0,1,1,0,-1⟩ 4),
   (15, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,1,-1⟩ 5),
   (156, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,1,-1⟩ 0)]

theorem valid123_0 : valid 0 S123_0 rows123_0 = true := by decide +kernel

def S123_1 : V := ⟨0,1,1,1,0⟩

def rows123_1 : Cert :=
  [(20, .excess 0 3 4),
   (45, .excess 2 3 4),
   (82, .excess 2 4 4),
   (172, .excess 3 4 4),
   (42, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (70, .monomial ⟨0,0,1,0,0⟩ ⟨0,0,0,0,1⟩ 5),
   (14, .monomial ⟨1,-1,-1,0,1⟩ ⟨0,0,0,1,0⟩ 1),
   (103, .monomial ⟨1,-1,0,-1,1⟩ ⟨0,0,1,0,0⟩ 1),
   (21, .monomial ⟨1,-1,0,0,0⟩ ⟨0,0,1,1,-1⟩ 4),
   (17, .monomial ⟨1,0,-1,-1,1⟩ ⟨0,1,0,0,0⟩ 5),
   (14, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,1,-1⟩ 5),
   (118, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,1,-1⟩ 1),
   (16, .monomial ⟨1,1,-1,-1,0⟩ ⟨0,0,0,0,1⟩ 4)]

theorem valid123_1 : valid 1 S123_1 rows123_1 = true := by decide +kernel

def S123_2 : V := ⟨0,1,1,1,0⟩

def rows123_2 : Cert :=
  [(51, .excess 0 3 4),
   (5, .excess 2 4 2),
   (215, .excess 3 4 4),
   (100, .monomial ⟨0,0,1,0,0⟩ ⟨0,0,0,0,1⟩ 5),
   (49, .monomial ⟨0,0,1,0,0⟩ ⟨0,0,0,1,0⟩ 5),
   (52, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (7, .monomial ⟨0,1,1,0,-1⟩ ⟨0,0,0,1,0⟩ 4),
   (7, .monomial ⟨1,-1,-1,0,1⟩ ⟨0,0,0,1,0⟩ 4),
   (92, .monomial ⟨1,-1,-1,0,1⟩ ⟨0,0,0,1,0⟩ 2),
   (15, .monomial ⟨1,-1,0,-1,1⟩ ⟨0,0,1,0,0⟩ 4),
   (12, .monomial ⟨1,-1,0,0,0⟩ ⟨0,0,1,1,-1⟩ 4),
   (145, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,1,-1⟩ 2)]

theorem valid123_2 : valid 2 S123_2 rows123_2 = true := by decide +kernel

def S123_3 : V := ⟨0,1,1,1,0⟩

def rows123_3 : Cert :=
  [(14, .gcd 0 1 4),
   (25, .excess 0 2 4),
   (81, .excess 1 4 3),
   (48, .gcd 2 3 4),
   (104, .excess 2 4 3),
   (129, .excess 3 4 4),
   (31, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (50, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (34, .monomial ⟨1,-1,-1,-1,1⟩ ⟨0,0,0,0,0⟩ 5),
   (25, .monomial ⟨1,-1,-1,0,1⟩ ⟨0,0,0,1,0⟩ 5),
   (25, .monomial ⟨1,-1,0,0,0⟩ ⟨0,0,1,1,-1⟩ 4),
   (112, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,1,-1⟩ 5),
   (28, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,1,-1⟩ 3),
   (11, .monomial ⟨1,1,-1,-1,0⟩ ⟨0,0,0,0,1⟩ 4)]

theorem valid123_3 : valid 3 S123_3 rows123_3 = true := by decide +kernel

def S0123_0 : V := ⟨1,1,1,1,0⟩

def rows0123_0 : Cert :=
  [(227, .clock 1),
   (42, .gcd 1 3 4),
   (42, .excess 1 4 0),
   (158, .gcd 2 3 4),
   (145, .excess 2 3 4),
   (72, .excess 2 4 4),
   (86, .excess 2 4 0),
   (537, .excess 3 4 4),
   (428, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,1,-1⟩ 0),
   (172, .monomial ⟨1,0,1,1,-1⟩ ⟨0,1,0,0,0⟩ 0),
   (27, .monomial ⟨1,1,0,1,-1⟩ ⟨0,0,1,0,0⟩ 0),
   (27, .monomial ⟨1,1,1,0,-1⟩ ⟨0,0,0,1,0⟩ 0)]

theorem valid0123_0 : valid 0 S0123_0 rows0123_0 = true := by decide +kernel

def S0123_1 : V := ⟨1,1,1,1,0⟩

def rows0123_1 : Cert :=
  [(28, .clock 2),
   (58, .excess 2 4 4),
   (22, .excess 2 4 1),
   (96, .excess 3 4 4),
   (42, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (1, .monomial ⟨0,1,0,0,0⟩ ⟨0,0,1,1,-1⟩ 1),
   (39, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,1,-1⟩ 1),
   (24, .monomial ⟨1,0,1,1,-1⟩ ⟨0,1,0,0,0⟩ 1),
   (90, .monomial ⟨1,1,0,1,-1⟩ ⟨0,0,1,0,0⟩ 1),
   (38, .monomial ⟨1,1,1,0,-1⟩ ⟨0,0,0,1,0⟩ 5),
   (1, .monomial ⟨1,1,1,0,-1⟩ ⟨0,0,0,1,0⟩ 1)]

theorem valid0123_1 : valid 1 S0123_1 rows0123_1 = true := by decide +kernel

def S0123_2 : V := ⟨1,1,1,1,0⟩

def rows0123_2 : Cert :=
  [(26, .gcd 1 2 4),
   (6, .excess 2 4 4),
   (286, .excess 3 4 4),
   (28, .excess 3 4 2),
   (89, .monomial ⟨0,0,1,0,0⟩ ⟨0,0,0,0,1⟩ 5),
   (94, .monomial ⟨0,1,-1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (11, .monomial ⟨0,1,0,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (96, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,1,-1⟩ 2),
   (7, .monomial ⟨1,1,0,1,-1⟩ ⟨0,0,1,0,0⟩ 5),
   (51, .monomial ⟨1,1,0,1,-1⟩ ⟨0,0,1,0,0⟩ 2),
   (303, .monomial ⟨1,1,1,0,-1⟩ ⟨0,0,0,1,0⟩ 2)]

theorem valid0123_2 : valid 2 S0123_2 rows0123_2 = true := by decide +kernel

def S0123_3 : V := ⟨1,1,1,1,0⟩

def rows0123_3 : Cert :=
  [(3, .excess 1 2 4),
   (419, .excess 3 4 4),
   (3, .monomial ⟨0,0,0,1,0⟩ ⟨0,0,0,0,1⟩ 5),
   (893, .monomial ⟨0,0,1,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (627, .monomial ⟨0,1,-1,0,0⟩ ⟨0,0,0,0,1⟩ 4),
   (119, .monomial ⟨0,1,0,-1,0⟩ ⟨0,0,0,0,1⟩ 4),
   (231, .monomial ⟨1,0,0,0,0⟩ ⟨0,1,1,1,-1⟩ 3),
   (347, .monomial ⟨1,0,1,1,-1⟩ ⟨0,1,0,0,0⟩ 3),
   (347, .monomial ⟨1,1,0,1,-1⟩ ⟨0,0,1,0,0⟩ 3),
   (653, .monomial ⟨1,1,1,0,-1⟩ ⟨0,0,0,1,0⟩ 3)]

theorem valid0123_3 : valid 3 S0123_3 rows0123_3 = true := by decide +kernel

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

def feasible (branch : Nat) (s : V) (μ : Col → ℝ) (e : ℝ) : Prop :=
  0 ≤ e ∧ e ≤ 1/10000000 ∧
  (∀ x ∈ columns s, 0 ≤ μ x) ∧
  ((1-2*e)/5 ≤ integral μ (fun _ => 1) (columns s)) ∧
  (∀ r : Row, r.admissible branch = true →
    integral μ (fun x => r.eval x) (columns s) ≤ 200*e)

theorem upper {branch : Nat} {s : V} {μ : Col → ℝ} {e : ℝ} (hf : feasible branch s μ e)
    (rs : Cert) (ok : rs.all (fun r => r.2.admissible branch) = true) :
    integral μ (fun x => score x rs) (columns s) ≤ (weight rs : ℝ)*(200*e) := by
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

theorem impossible {branch : Nat} {s : V} {rs : Cert} (ok : valid branch s rs = true)
    (μ : Col → ℝ) (e : ℝ) : ¬ feasible branch s μ e := by
  intro hf
  rw [valid, Bool.and_eq_true, Bool.and_eq_true, decide_eq_true_eq] at ok
  have h₁ := upper hf rs ok.1.2
  have h₂ := lower rs _ hf.2.2.1 ok.2
  have h₃ : (weight rs : ℝ) ≤ 3700 := by exact_mod_cast ok.1.1
  have h₄ := mul_le_mul_of_nonneg_right h₃ (show 0 ≤ 200*e by linarith [hf.1])
  linarith only [h₁, h₂, h₄, hf.2.2.2.1, hf.2.1]

def casesList : List (V × Nat) := [(S12,5), (S13,5), (S23,5), (S01,5), (S02,5), (S03,5), (S012,5), (S013,5), (S023_0,0), (S023_1,1), (S023_2,2), (S023_3,3), (S123_0,0), (S123_1,1), (S123_2,2), (S123_3,3), (S0123_0,0), (S0123_1,1), (S0123_2,2), (S0123_3,3)]

theorem exclusion {w : V × Nat} (hs : w ∈ casesList) (μ : Col → ℝ) (e : ℝ) :
    ¬ feasible w.2 w.1 μ e := by
  simp only [casesList, List.mem_cons, List.not_mem_nil, or_false] at hs
  rcases hs with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact impossible valid12 μ e
  · exact impossible valid13 μ e
  · exact impossible valid23 μ e
  · exact impossible valid01 μ e
  · exact impossible valid02 μ e
  · exact impossible valid03 μ e
  · exact impossible valid012 μ e
  · exact impossible valid013 μ e
  · exact impossible valid023_0 μ e
  · exact impossible valid023_1 μ e
  · exact impossible valid023_2 μ e
  · exact impossible valid023_3 μ e
  · exact impossible valid123_0 μ e
  · exact impossible valid123_1 μ e
  · exact impossible valid123_2 μ e
  · exact impossible valid123_3 μ e
  · exact impossible valid0123_0 μ e
  · exact impossible valid0123_1 μ e
  · exact impossible valid0123_2 μ e
  · exact impossible valid0123_3 μ e
#print axioms exclusion
end Collatz.Cubic
