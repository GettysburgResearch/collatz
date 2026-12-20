import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Five states and an arbitrary ascent inside a program block.
The signed anchors in the two finite tables serve only to specify residues.
The main theorem applies to arbitrary integral lifts.
-/

namespace CriticalFive

def T (x : ℤ) := if x % 2 = 0 then x / 2 else (3*x+1) / 2
def bit (x : ℤ) : ℕ := if x % 2 = 0 then 0 else 1

def run (n : ℕ) (x : ℤ) : ℤ × ℕ :=
  match n with
  | 0 => (x,0)
  | k+1 =>
    let y := run k x
    (T y.1, y.2 + bit y.1)

lemma split_run (x : ℤ) (m n : ℕ) (u v : ℤ) (p q : ℕ)
    (hu : run m x = (u,p)) (hv : run n u = (v,q)) :
    run (m+n) x = (v,p+q) := by
  induction n generalizing v q with
  | zero =>
    simp [run] at hv
    obtain ⟨rfl,rfl⟩ := hv
    simpa using hu
  | succ n ih =>
    obtain ⟨w,c,hw⟩ : ∃ w c, run n u = (w,c) := ⟨_,_,rfl⟩
    simp only [run, hw, Prod.mk.injEq] at hv
    obtain ⟨rfl,rfl⟩ := hv
    rw [← Nat.add_assoc, run, ih w c hw, Nat.add_assoc]

lemma lift (n : ℕ) (x h : ℤ) :
    run n (x + 2^n*h) = ((run n x).1 + 3^(run n x).2*h, (run n x).2) := by
  induction n generalizing h with
  | zero => simp [run]
  | succ n ih =>
    rw [pow_succ, mul_assoc, run, ih, run]
    obtain ⟨u,c,hu⟩ : ∃ u c, run n x = (u,c) := ⟨_,_,rfl⟩
    rw [hu]
    change (T (u+3^c*(2*h)), c + bit (u+3^c*(2*h))) =
      (T u + 3^(c+bit u)*h,c+bit u)
    have eq : u+3^c*(2*h) = u+2*(3^c*h) := by ring
    rw [eq]
    simp only [T, bit, Int.add_mul_emod_self_left]
    rw [show 3^(c+ (if u % 2 = 0 then 0 else 1 : ℕ))*h = (3:ℤ)^(if u % 2 = 0 then 0 else 1 : ℕ)*(3^c*h) by rw [pow_add]; ring]
    split <;> simp <;> omega

def d : Fin 5 → ℤ
  | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 7 | _ => 10

def h : Fin 5 → ℕ
  | 0 => 0 | 1 => 10 | 2 => 24 | 3 => 17 | _ => 7

def p : Fin 5 → Fin 5
  | 0 => 4 | 1 => 1 | 2 => 0 | 3 => 2 | _ => 3

def R : ℤ := 227173386544968089795
def V : ℤ := 252657212304059462359

theorem entry (i : Fin 5) :
    run 131 (-90251439 + d i) = (-1,66 + h i) := by
  match i with
  | 0 | 1 | 2 | 3 | 4 => decide +kernel

theorem exit_table (i : Fin 5) :
    run 68 (3^(h i) * R - 1) = (V + d (p i),43 - h i) := by
  match i with
  | 0 | 1 | 2 | 3 | 4 => decide +kernel

lemma ascent (l : ℕ) (y : ℤ) :
    run l (-1+2^l*y) = (-1+3^l*y,l) := by
  induction l generalizing y with
  | zero => simp [run]
  | succ l ih =>
    rw [pow_succ, mul_assoc, run, ih, pow_succ]
    change (T (-1+3^l*(2*y)), l + bit (-1+3^l*(2*y))) =
      (-1+3^l*3*y,l+1)
    rw [show 3^l*(2*y) = 2*(3^l*y) by ring]
    simp only [T, bit, Int.add_mul_emod_self_left]
    ring_nf
    simp; omega

theorem return_five (i : Fin 5) (l : ℕ) (u v : ℤ)
    (hc : 3^(66+l)*u = R+2^68*v) :
    run (199+l) (-90251439 + 2^(131+l)*u + d i) =
      (V + 3^43*v + d (p i),109+l) := by
  have hh : h i ≤ 43 := by
    match i with
    | 0 | 1 | 2 | 3 | 4 => decide
  have ha := lift 131 (-90251439 + d i) (2^l*u)
  rw [entry] at ha
  have hb := ascent l (3^(66+h i)*u)
  have he := lift 68 (3^(h i)*R-1) (3^(h i)*v)
  rw [exit_table] at he
  have join := split_run _ _ _ _ _ _ _ ha (by
    rw [show (-1:ℤ)+3^(66+h i)*(2^l*u) = -1+2^l*(3^(66+h i)*u) by ring]
    exact hb : run l _ = (-1 + 3^l * (3^(66+h i)*u),l))
  have key : -1 + 3^l * (3^(66+h i)*u) = 3^(h i)*R-1 + 2^68*(3^(h i)*v) := by
    calc
      _ = 3^(h i)*(3^(66+l)*u)-1 := by simp only [pow_add]; ring
      _ = _ := by rw [hc]; ring
  rw [key] at join
  have result := split_run _ _ _ _ _ _ _ join he
  have hh' : 43-h i+h i = 43 := by omega
  rw [show (3:ℤ)^(43-h i)*(3^(h i)*v) = 3^43*v by
    rw [← mul_assoc, ← pow_add, hh']] at result
  rw [show 199+l = 131+l+68 by omega,
      show -90251439 + 2^(131+l)*u + d i = -90251439+d i + 2^131*(2^l*u) by
        rw [pow_add]; ring, result]
  congr 1
  · ring
  · omega

#print axioms return_five
end CriticalFive
