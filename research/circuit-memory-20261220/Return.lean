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

namespace CriticalFive

-- Three 59-step rows of Stérin, represented by an input anchor,
-- output anchor and permutation in image notation.
def rowIn : Fin 3 → ℤ
  | 0 => 481830689072578523
  | 1 => 186625194282217882
  | _ => 183098079513016552

def rowOut : Fin 3 → ℤ
  | 0 => 13939505713147609
  | 1 => 5399122598275177
  | _ => 5297082114779110

def perm : Fin 3 → Fin 5 → Fin 5
  | 0, i => i
  | 1, 0 => 1
  | 1, 1 => 2
  | 1, 2 => 0
  | 1, i => i
  | _, i => i + 1

theorem base_row (j : Fin 3) (i : Fin 5) :
    run 59 (rowIn j + d i) = (rowOut j + d (perm j i),34) := by
  match j with
  | 0 | 1 | 2 =>
    match i with
    | 0 | 1 | 2 | 3 | 4 => decide +kernel

-- A literal-controlled letter followed by a tunable ascent.
theorem letter (j : Fin 3) (i : Fin 5) (l : ℕ) (z u v : ℤ)
    (hc : 3^(66+l)*u = R+2^68*v)
    (hj : rowOut j + 3^34*z = -90251439 + 2^(131+l)*u) :
    run (258+l) (rowIn j + 2^59*z + d i) =
      (V + 3^43*v + d (p (perm j i)),143+l) := by
  have a := lift 59 (rowIn j + d i) z
  rw [base_row] at a
  change run 59 (rowIn j + d i + 2^59*z) = (rowOut j + d (perm j i) + 3^34*z,34) at a
  rw [add_right_comm (rowOut j), hj] at a
  have b := split_run _ _ _ _ _ _ _ a (return_five (perm j i) l u v hc)
  rw [show 258+l = 59+(199+l) by omega, add_right_comm (rowIn j), b]
  congr 1
  omega

#print axioms letter
end CriticalFive

namespace CriticalFive

-- Exact prefix tests with a/b the multiplier at the current date.
def inBand (a b : ℕ) : Bool :=
  decide (b < 2^32 * a ∧ a < 2^39 * b)

def prefixes : ℕ → ℤ → ℕ → ℕ → Bool
  | 0, _, a, b => inBand a b
  | n+1, x, a, b =>
    inBand a b && prefixes n (T x) (if bit x = 0 then a else 3*a) (2*b)

set_option maxRecDepth 8000 in
set_option maxHeartbeats 2000000 in
theorem row_prefixes (j : Fin 3) (i : Fin 5) :
    prefixes 59 (rowIn j + d i) 1 1 = true := by
  match j with
  | 0 | 1 | 2 =>
    match i with
    | 0 | 1 | 2 | 3 | 4 => decide +kernel

def shortU : ℤ := 98371706917689804521
def longU : ℤ := 131173204032347543459

theorem compatible :
    (3^(66+53)*shortU - R) % 2^68 = 0 ∧
    (3^(66+54)*longU - R) % 2^68 = 0 := by decide +kernel

set_option maxRecDepth 8000 in
set_option maxHeartbeats 2000000 in
theorem return_prefixes (i : Fin 5) :
    prefixes 252 (-90251439 + 2^(131+53)*shortU + d i) (3^34) (2^59) = true ∧
    prefixes 253 (-90251439 + 2^(131+54)*longU + d i) (3^34) (2^59) = true := by
  match i with
  | 0 | 1 | 2 | 3 | 4 => decide +kernel

#print axioms row_prefixes
#print axioms compatible
#print axioms return_prefixes
end CriticalFive

namespace CriticalFive

theorem prefixes_lift (n : ℕ) (x z : ℤ) (a b : ℕ) :
    prefixes n (x + 2^n*z) a b = prefixes n x a b := by
  induction n generalizing x z a b with
  | zero => rfl
  | succ n ih =>
    have e := lift 1 x (2^n*z)
    rw [pow_succ', mul_assoc]
    simp only [pow_one, run, Nat.zero_add, Prod.mk.injEq] at e
    rw [prefixes, prefixes, e.1, e.2, show 3^(bit x)*(2^n*z) = 2^n*(3^(bit x)*z) by ring, ih]

theorem prefix_meaning (n j : ℕ) (x : ℤ) (a b : ℕ)
    (h : prefixes n x a b = true) (le : j ≤ n) :
    inBand (a*3^(run j x).2) (b*2^j) = true := by
  induction j generalizing n x a b with
  | zero =>
    cases n <;> simp [prefixes, run] at h ⊢
    · exact h
    · exact h.1
  | succ j ih =>
    cases n with
    | zero => omega
    | succ n =>
      simp only [prefixes, Bool.and_eq_true] at h
      have h1 : run 1 x = (T x,bit x) := by simp [run]
      have h2 : run j (T x) = ((run j (T x)).1, (run j (T x)).2) := rfl
      have eq := split_run _ _ _ _ _ _ _ h1 h2
      rw [Nat.add_comm 1 j] at eq
      have recH := ih n (T x) _ _ h.2 (by omega)
      rw [eq, pow_add, pow_succ]
      change inBand (a*(3^bit x*3^(run j (T x)).2)) (b*(2^j*2)) = true
      rw [show b*(2^j*2) = 2*b*2^j by ring]
      have e : a*3^bit x = if bit x = 0 then a else 3*a := by
        unfold bit
        split <;> simp
        ring
      rw [← mul_assoc, e]
      exact recH

#print axioms prefixes_lift
#print axioms prefix_meaning
end CriticalFive
