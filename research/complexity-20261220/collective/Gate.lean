import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
A small-alphabet version of the mixed writer. The Lean theorem uses blocks of
four steps, three odd, giving 8*h+12 steps for a mixed target of h bits.
The faster tables and the analytic lower bounds are outside this file.
-/
namespace CollectiveGate

def T (x : ℤ) := if x % 2 = 0 then x/2 else (3*x+1)/2
def bit (x : ℤ) : ℕ := if x % 2 = 0 then 0 else 1

def run : ℕ → ℤ → ℤ × ℕ
  | 0, x => (x, 0)
  | k+1, x =>
      let r := run k (T x)
      (r.1, bit x + r.2)

theorem run_pos (k : ℕ) (x : ℤ) (hx : 0 < x) : 0 < (run k x).1 := by
  induction k generalizing x with
  | zero => exact hx
  | succ k ih =>
    apply ih (T x)
    unfold T
    split <;> omega

theorem join_run (k l s t : ℕ) (x y z : ℤ)
    (h : run k x = (y,s)) (g : run l y = (z,t)) :
    run (k+l) x = (z,s+t) := by
  induction k generalizing x s with
  | zero =>
    simp only [run, Prod.mk.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    simpa using g
  | succ k ih =>
    rw [Nat.succ_add]
    simp only [run, Prod.mk.injEq] at h
    obtain ⟨h₁, h₂⟩ := h
    have e : run k (T x) = (y, (run k (T x)).2) := Prod.ext h₁ rfl
    simp only [run, ih _ _ e, Prod.mk.injEq]
    exact ⟨trivial, by omega⟩

theorem cancel3 (k : ℕ) (u : ℤ) (h : (2:ℤ)^k ∣ 3*u) :
    (2:ℤ)^k ∣ u := by
  induction k generalizing u with
  | zero => simp
  | succ k ih =>
    obtain ⟨z,hz⟩ := h
    rw [pow_succ] at hz
    have even : 2 ∣ u := ⟨2^k*z-u, by linarith⟩
    obtain ⟨v,rfl⟩ := even
    obtain ⟨w,hw⟩ := ih v ⟨z, by linarith⟩
    exact ⟨w, by rw [hw, pow_succ]; ring⟩

theorem cancelPow (k s : ℕ) (u : ℤ) (h : (2:ℤ)^k ∣ 3^s*u) :
    (2:ℤ)^k ∣ u := by
  induction s with
  | zero => simpa using h
  | succ s ih =>
    apply ih
    apply cancel3
    rwa [pow_succ', mul_assoc] at h

def Row (k s : ℕ) (c : ℤ) :=
  ∀ x y : ℤ, 2^k*y = 3^s*x+c → run k x = (y,s)

theorem compose {k l s t : ℕ} {c d : ℤ} (f : Row k s c) (g : Row l t d) :
    Row (k+l) (s+t) (3^t*c+2^k*d) := by
  intro x z h
  rw [pow_add, pow_add, mul_comm ((3:ℤ)^s)] at h
  have dv : (2:ℤ)^k ∣ 3^t * (3^s*x+c) :=
    ⟨2^l*z-d, by linarith only [h]⟩
  obtain ⟨y, hy⟩ := cancelPow k t _ dv
  apply join_run _ _ _ _ _ _ _ (f x y hy.symm)
  apply g
  apply mul_left_cancel₀ (show (2:ℤ)^k ≠ 0 by positivity)
  linarith only [h, congrArg (fun a : ℤ => 3^t*a) hy]

def Letter (c : ℤ) := c = 19 ∨ c = 23 ∨ c = 29 ∨ c = 38

theorem evenRow : Row 1 0 0 := by
  intro x y h
  norm_num at h
  simp only [run, T, bit, Prod.mk.injEq]
  split <;> constructor <;> omega

theorem oddRow : Row 1 1 1 := by
  intro x y h
  norm_num at h
  simp only [run, T, bit, Prod.mk.injEq]
  split <;> constructor <;> omega

theorem letter_row (c : ℤ) (h : Letter c) : Row 4 3 c := by
  rcases h with rfl | rfl | rfl | rfl
  · exact compose (compose (compose oddRow oddRow) oddRow) evenRow
  · exact compose (compose (compose oddRow oddRow) evenRow) oddRow
  · exact compose (compose (compose oddRow evenRow) oddRow) oddRow
  · exact compose (compose (compose evenRow oddRow) oddRow) oddRow

def Reach (k s : ℕ) (d : ℤ) :=
  ∃ a b c f : ℤ, Row k s a ∧ Row k s b ∧ Row k s c ∧ Row k s f ∧
    a-b-c+f = 2^k*d

def Digit (d : ℤ) :=
  ∃ a b c f : ℤ, Letter a ∧ Letter b ∧ Letter c ∧ Letter f ∧ a-b-c+f = d

theorem reachable0 : Reach 0 0 0 := by
  have r : Row 0 0 0 := by
    intro x y h
    simp at h
    simp [run,h]
  exact ⟨0,0,0,0,r,r,r,r,by decide⟩

theorem attach {k s : ℕ} {d e u : ℤ} (he : Reach k s e)
    (hu : Digit u) (h : 16*d = 27*e+u) : Reach (k+4) (s+3) d := by
  obtain ⟨a,b,c,f,ha,hb,hc,hf,H⟩ := he
  obtain ⟨A,B,C,F,hA,hB,hC,hF,H'⟩ := hu
  refine ⟨_,_,_,_,compose ha (letter_row _ hA), compose hb (letter_row _ hB),
    compose hc (letter_row _ hC), compose hf (letter_row _ hF), ?_⟩
  rw [pow_add]
  linarith only [H, congrArg (fun z : ℤ => 2^k*z) h, congrArg (fun z : ℤ => 2^k*z) H']

private theorem neg38 : Digit (-38) := by
  refine ⟨19,38,38,19,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg21 : Digit (-21) := by
  refine ⟨23,38,29,23,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg20 : Digit (-20) := by
  refine ⟨19,29,29,19,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg16 : Digit (-16) := by
  refine ⟨23,29,29,19,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg13 : Digit (-13) := by
  refine ⟨29,38,23,19,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg12 : Digit (-12) := by
  refine ⟨23,29,29,23,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg11 : Digit (-11) := by
  refine ⟨23,38,19,23,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg10 : Digit (-10) := by
  refine ⟨38,38,29,19,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg9 : Digit (-9) := by
  refine ⟨38,38,38,29,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg8 : Digit (-8) := by
  refine ⟨19,23,23,19,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg6 : Digit (-6) := by
  refine ⟨38,38,29,23,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg5 : Digit (-5) := by
  refine ⟨29,38,19,23,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg4 : Digit (-4) := by
  refine ⟨38,38,23,19,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg3 : Digit (-3) := by
  refine ⟨29,38,23,29,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg2 : Digit (-2) := by
  refine ⟨23,29,19,23,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem neg1 : Digit (-1) := by
  refine ⟨38,29,29,19,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos0 : Digit (0) := by
  refine ⟨38,38,38,38,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos1 : Digit (1) := by
  refine ⟨29,38,19,29,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos2 : Digit (2) := by
  refine ⟨29,23,23,19,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos3 : Digit (3) := by
  refine ⟨38,29,29,23,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos4 : Digit (4) := by
  refine ⟨38,38,19,23,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos5 : Digit (5) := by
  refine ⟨38,29,23,19,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos6 : Digit (6) := by
  refine ⟨38,38,23,29,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos8 : Digit (8) := by
  refine ⟨23,19,19,23,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos9 : Digit (9) := by
  refine ⟨38,38,29,38,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos10 : Digit (10) := by
  refine ⟨38,38,19,29,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos11 : Digit (11) := by
  refine ⟨38,23,23,19,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos12 : Digit (12) := by
  refine ⟨29,23,23,29,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos13 : Digit (13) := by
  refine ⟨38,29,19,23,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos16 : Digit (16) := by
  refine ⟨29,23,19,29,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos20 : Digit (20) := by
  refine ⟨29,19,19,29,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos21 : Digit (21) := by
  refine ⟨38,23,23,29,?_,?_,?_,?_,?_⟩ <;> simp [Letter]
private theorem pos38 : Digit (38) := by
  refine ⟨38,19,19,38,?_,?_,?_,?_,?_⟩ <;> simp [Letter]

def Back (d : ℤ) := ∃ e u : ℤ, Digit u ∧ 16*d = 27*e+u ∧ -38 ≤ u ∧ u ≤ 38

private theorem backDigit (d u : ℤ) (hu : Digit u)
    (h : 16*d % 27 = u % 27) (hu₀ : -38 ≤ u) (hu₁ : u ≤ 38) : Back d := by
  refine ⟨(16*d-u)/27, u, hu, ?_, hu₀, hu₁⟩
  omega

set_option maxHeartbeats 1000000 in
theorem cover (d : ℤ) : Back d := by
  have cases : 16*d % 27 = 0 ∨
      16*d % 27 = 1 ∨
      16*d % 27 = 2 ∨
      16*d % 27 = 3 ∨
      16*d % 27 = 4 ∨
      16*d % 27 = 5 ∨
      16*d % 27 = 6 ∨
      16*d % 27 = 7 ∨
      16*d % 27 = 8 ∨
      16*d % 27 = 9 ∨
      16*d % 27 = 10 ∨
      16*d % 27 = 11 ∨
      16*d % 27 = 12 ∨
      16*d % 27 = 13 ∨
      16*d % 27 = 14 ∨
      16*d % 27 = 15 ∨
      16*d % 27 = 16 ∨
      16*d % 27 = 17 ∨
      16*d % 27 = 18 ∨
      16*d % 27 = 19 ∨
      16*d % 27 = 20 ∨
      16*d % 27 = 21 ∨
      16*d % 27 = 22 ∨
      16*d % 27 = 23 ∨
      16*d % 27 = 24 ∨
      16*d % 27 = 25 ∨
      16*d % 27 = 26 := by omega
  rcases cases with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
  · exact backDigit d (0) pos0 h (by decide) (by decide)
  · exact backDigit d (1) pos1 h (by decide) (by decide)
  · exact backDigit d (2) pos2 h (by decide) (by decide)
  · exact backDigit d (3) pos3 h (by decide) (by decide)
  · exact backDigit d (4) pos4 h (by decide) (by decide)
  · exact backDigit d (5) pos5 h (by decide) (by decide)
  · exact backDigit d (6) pos6 h (by decide) (by decide)
  · exact backDigit d (-20) neg20 h (by decide) (by decide)
  · exact backDigit d (8) pos8 h (by decide) (by decide)
  · exact backDigit d (9) pos9 h (by decide) (by decide)
  · exact backDigit d (10) pos10 h (by decide) (by decide)
  · exact backDigit d (11) pos11 h (by decide) (by decide)
  · exact backDigit d (12) pos12 h (by decide) (by decide)
  · exact backDigit d (13) pos13 h (by decide) (by decide)
  · exact backDigit d (-13) neg13 h (by decide) (by decide)
  · exact backDigit d (-12) neg12 h (by decide) (by decide)
  · exact backDigit d (-11) neg11 h (by decide) (by decide)
  · exact backDigit d (-10) neg10 h (by decide) (by decide)
  · exact backDigit d (-9) neg9 h (by decide) (by decide)
  · exact backDigit d (-8) neg8 h (by decide) (by decide)
  · exact backDigit d (20) pos20 h (by decide) (by decide)
  · exact backDigit d (-6) neg6 h (by decide) (by decide)
  · exact backDigit d (-5) neg5 h (by decide) (by decide)
  · exact backDigit d (-4) neg4 h (by decide) (by decide)
  · exact backDigit d (-3) neg3 h (by decide) (by decide)
  · exact backDigit d (-2) neg2 h (by decide) (by decide)
  · exact backDigit d (-1) neg1 h (by decide) (by decide)

theorem initial (d : ℤ) (lo : -5 ≤ d) (hi : d ≤ 5) : Reach 12 9 d := by
  have cases : d = (-5) ∨ d = (-4) ∨ d = (-3) ∨ d = (-2) ∨ d = (-1) ∨ d = (0) ∨ d = (1) ∨ d = (2) ∨ d = (3) ∨ d = (4) ∨ d = (5) := by omega
  rcases cases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact (attach (d := (-5)) (attach (d := (-3)) (attach (d := (-1)) reachable0 neg16 (by decide)) neg21 (by decide)) pos1 (by decide))
  · exact (attach (d := (-4)) (attach (d := (-2)) (attach (d := (-1)) reachable0 neg16 (by decide)) neg5 (by decide)) neg10 (by decide))
  · exact (attach (d := (-3)) (attach (d := (-2)) (attach (d := (-1)) reachable0 neg16 (by decide)) neg5 (by decide)) pos6 (by decide))
  · exact (attach (d := (-2)) (attach (d := (-1)) (attach (d := (-1)) reachable0 neg16 (by decide)) pos11 (by decide)) neg5 (by decide))
  · exact (attach (d := (-1)) (attach (d := (-2)) (attach (d := (-1)) reachable0 neg16 (by decide)) neg5 (by decide)) pos38 (by decide))
  · exact (attach (d := (0)) (attach (d := (0)) (attach (d := (0)) reachable0 pos0 (by decide)) pos0 (by decide)) pos0 (by decide))
  · exact (attach (d := (1)) (attach (d := (2)) (attach (d := (1)) reachable0 pos16 (by decide)) pos5 (by decide)) neg38 (by decide))
  · exact (attach (d := (2)) (attach (d := (1)) (attach (d := (1)) reachable0 pos16 (by decide)) neg11 (by decide)) pos5 (by decide))
  · exact (attach (d := (3)) (attach (d := (2)) (attach (d := (1)) reachable0 pos16 (by decide)) pos5 (by decide)) neg6 (by decide))
  · exact (attach (d := (4)) (attach (d := (2)) (attach (d := (1)) reachable0 pos16 (by decide)) pos5 (by decide)) pos10 (by decide))
  · exact (attach (d := (5)) (attach (d := (3)) (attach (d := (1)) reachable0 pos16 (by decide)) pos21 (by decide)) neg1 (by decide))

theorem interpolation (h : ℕ) (d : ℤ) (lo : -(2^h+4) ≤ d) (hi : d ≤ 2^h+4) :
    Reach (8*h+12) (6*h+9) d := by
  induction h generalizing d with
  | zero => exact initial d (by simpa using lo) (by simpa using hi)
  | succ h ih =>
    obtain ⟨e,u,hu,h₁,hu₀,hu₁⟩ := cover d
    obtain ⟨f,v,hv,h₂,hv₀,hv₁⟩ := cover e
    rw [pow_succ] at lo hi
    have hf := ih f (by omega) (by omega)
    rw [show 8*(h+1)+12 = 8*h+12+4+4 by omega,
        show 6*(h+1)+9 = 6*h+9+3+3 by omega]
    exact attach (attach hf hv h₂) hu h₁

theorem solveThree (k : ℕ) (u : ℤ) : ∃ x z : ℤ, 3*x = u + 2^k*z := by
  induction k with
  | zero => exact ⟨0,-u, by ring⟩
  | succ k ih =>
    obtain ⟨x,z,h⟩ := ih
    exact ⟨x+2^k*z, 2*z, by rw [pow_succ]; linarith⟩

theorem solve (k s : ℕ) (u : ℤ) : ∃ x z : ℤ, 3^s*x = u + 2^k*z := by
  induction s with
  | zero => exact ⟨u,0, by ring⟩
  | succ s ih =>
    obtain ⟨x,z,h⟩ := ih
    obtain ⟨y,t,g⟩ := solveThree k x
    refine ⟨y, z+3^s*t, ?_⟩
    rw [pow_succ, mul_assoc, g, mul_add, h]
    ring

/-- Every lift of the seed class gives the target residue and prescribed count. -/
def Outcome (k s h : ℕ) (x y : ℤ) :=
  ∀ t : ℤ, ∃ z : ℤ, run k (x+2^(k+h)*t) = (y+2^h*z,s)

theorem realize {k s h : ℕ} {x y c z : ℤ} (r : Row k s c)
    (e : 3^s*x = 2^k*y - c + 2^(k+h)*z) : Outcome k s h x y := by
  intro t
  refine ⟨z+3^s*t, r _ _ ?_⟩
  rw [mul_add (3^s), e, pow_add]
  ring

/-- A four-entry program with one additive relation on its seed table. -/
theorem fourEntry (h : ℕ) (a b c d : ℤ)
    (lo : -(2^h+4) ≤ a-b-c+d) (hi : a-b-c+d ≤ 2^h+4) :
    ∃ x y z : ℤ,
      Outcome (8*h+12) (6*h+9) h x a ∧
      Outcome (8*h+12) (6*h+9) h y b ∧
      Outcome (8*h+12) (6*h+9) h z c ∧
      Outcome (8*h+12) (6*h+9) h (y+z-x) d := by
  obtain ⟨A,B,C,D,rA,rB,rC,rD,hD⟩ := interpolation h _ lo hi
  let k := 8*h+12
  let s := 6*h+9
  obtain ⟨x,X,hx⟩ := solve (k+h) s (2^k*a-A)
  obtain ⟨y,Y,hy⟩ := solve (k+h) s (2^k*b-B)
  obtain ⟨z,Z,hz⟩ := solve (k+h) s (2^k*c-C)
  refine ⟨x,y,z,realize rA hx,realize rB hy,realize rC hz,realize (z := Y+Z-X) rD ?_⟩
  dsimp [k,s] at hx hy hz
  linarith only [hD,hx,hy,hz]

def PositiveOutcome (k s h : ℕ) (x y : ℤ) :=
  0 < x ∧ ∃ z : ℤ, run k x = (y+2^h*z,s)

theorem positiveShift {k s h : ℕ} {x y : ℤ} (good : Outcome k s h x y)
    (t : ℤ) (ht : 0 ≤ t) (hx : 0 < x+t) :
    PositiveOutcome k s h (x+2^(k+h)*t) y := by
  have h₁ : (1:ℤ) ≤ 2^(k+h) := by
    have : (0:ℤ) < 2^(k+h) := by positivity
    omega
  exact ⟨by nlinarith only [hx,mul_le_mul_of_nonneg_right h₁ ht], good t⟩

theorem targetShift {k s h : ℕ} {x y : ℤ}
    (good : Outcome k s h x y) (u : ℤ) : Outcome k s h x (y+2^h*u) := by
  intro t
  obtain ⟨z,hz⟩ := good t
  refine ⟨z-u, ?_⟩
  rw [hz]
  congr 1
  ring

/-- All four targets may be supplied independently. Only their residues matter. -/
theorem arbitraryTargets (h : ℕ) (a b c d : ℤ) :
    ∃ x y z : ℤ,
      Outcome (8*h+12) (6*h+9) h x a ∧
      Outcome (8*h+12) (6*h+9) h y b ∧
      Outcome (8*h+12) (6*h+9) h z c ∧
      Outcome (8*h+12) (6*h+9) h (y+z-x) d := by
  let v := a-b-c+d
  let M := (2:ℤ)^h
  have hM : 0 < M := by dsimp [M]; positivity
  have lo := Int.emod_nonneg v (ne_of_gt hM)
  have hi := Int.emod_lt_of_pos v hM
  let d' := v % M - a + b + c
  have hid : d = d' + M*(v/M) := by
    have ht := Int.emod_add_mul_ediv v M
    dsimp [d']
    dsimp [v] at *
    linarith
  obtain ⟨x,y,z,hx,hy,hz,hw⟩ := fourEntry h a b c d'
    (by change -(M+4) ≤ _; dsimp [d']; omega)
    (by change _ ≤ M+4; dsimp [d']; omega)
  refine ⟨x,y,z,hx,hy,hz,?_⟩
  rw [hid]
  exact targetShift hw (v/M)

/-- A common shift keeps the entire affine table positive. -/
theorem positiveTargets (h : ℕ) (A₀ B₀ C₀ d : ℤ) :
    ∃ a b c : ℤ,
      PositiveOutcome (8*h+12) (6*h+9) h a A₀ ∧
      PositiveOutcome (8*h+12) (6*h+9) h (a+b) B₀ ∧
      PositiveOutcome (8*h+12) (6*h+9) h (a+c) C₀ ∧
      PositiveOutcome (8*h+12) (6*h+9) h (a+b+c) d := by
  obtain ⟨x,y,z,hx,hy,hz,hw⟩ := arbitraryTargets h A₀ B₀ C₀ d
  let t := 1 + |x| + |y| + |z|
  have tx := le_abs_self x
  have ty := neg_le_abs y
  have tz := neg_le_abs z
  have tx' := neg_le_abs x
  have hy' := abs_nonneg y
  have hz' := abs_nonneg z
  have hx' := abs_nonneg x
  have ht : 0 ≤ t := by dsimp [t]; omega
  have A := positiveShift hx t ht (by dsimp [t]; omega)
  have B := positiveShift hy t ht (by dsimp [t]; omega)
  have C := positiveShift hz t ht (by dsimp [t]; omega)
  have D := positiveShift hw t ht (by dsimp [t]; omega)
  let m := 2^(8*h+12+h)*t
  refine ⟨x+m,y-x,z-x,A,?_,?_,?_⟩
  · rwa [show x+m+(y-x) = y+m by ring]
  · rwa [show x+m+(z-x) = z+m by ring]
  · rwa [show x+m+(y-x)+(z-x) = y+z-x+m by ring]


theorem andGate (h : ℕ) (d : ℤ) :
    ∃ a b c : ℤ,
      PositiveOutcome (8*h+12) (6*h+9) h a 0 ∧
      PositiveOutcome (8*h+12) (6*h+9) h (a+b) 0 ∧
      PositiveOutcome (8*h+12) (6*h+9) h (a+c) 0 ∧
      PositiveOutcome (8*h+12) (6*h+9) h (a+b+c) d :=
  positiveTargets h 0 0 0 d


/- A separate two-output example on all sixteen positive ordinary launches. -/
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1500000 in
theorem twoProducts : ∀ x y z t : Bool,
    let X : ℤ := 11337 + 6063*((x.toNat : ℤ)+y.toNat) - 1536*((z.toNat : ℤ)+t.toNat)
    0 < X ∧ (run 12 X).2 = 8 ∧
    (run 12 X).1 % 4 = (2*(x.toNat : ℤ)*y.toNat - (z.toNat : ℤ)*t.toNat) % 4 := by
  decide +kernel

#print axioms andGate
#print axioms positiveTargets
#print axioms twoProducts
end CollectiveGate
