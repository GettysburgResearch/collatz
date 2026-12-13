import Std

/-!
The coefficient version of the two commuting operators in CARTIER_TOWER.md.
Work over the two-element field by representing a series by its support.
This checks the support recursion, its even section, and the criterion for
hitting 1. It makes no assumptions on invariant labels or orbit behavior.
It does not formalize curves or ramification.
-/
namespace CartierTower

/-- Coefficients of y₀ = 1 and y_{j+1} = y_{j+1}² + X^(3^j) y_j². -/
def coeff : Nat → Nat → Prop
  | 0, n => n = 0
  | _+1, 0 => False
  | j+1, n+1 =>
      if (n+1)%2 = 0 then coeff (j+1) ((n+1)/2)
      else 3^j ≤ n+1 ∧ coeff j (((n+1)-3^j)/2)
termination_by j n => j + n
decreasing_by
  · omega
  · have h : (n+1-3^j)/2 ≤ n+1 :=
      Nat.le_trans (Nat.div_le_self _ _) (Nat.sub_le _ _)
    omega

theorem even_coeff (j n : Nat) : coeff j (2*n) ↔ coeff j n := by
  cases j with
  | zero => rw [coeff, coeff]; omega
  | succ j =>
    cases n with
    | zero => rfl
    | succ n =>
      have h : 2 * (n + 1) = (2*n+1)+1 := by omega
      rw [h, coeff, ite_eq_left (by omega), show (2*n+1+1)/2=n+1 by omega]

theorem odd_coeff (j n : Nat) (hn : n%2 = 1) :
    coeff (j+1) n ↔ 3^j ≤ n ∧ coeff j ((n-3^j)/2) := by
  cases n with
  | zero => omega
  | succ n => rw [coeff, ite_eq_right (by omega)]

theorem three_odd (j : Nat) : 3^j%2 = 1 := by
  induction j with
  | zero => decide
  | succ j ih => rw [Nat.pow_succ]; omega

/-- Rows are series for logarithmic differentials, with dX/X suppressed. -/
abbrev Family := Nat → Nat → Prop

def Ω (x : Nat) : Family :=
  fun j n => 3^j*x ≤ n ∧ coeff j (n-3^j*x)

def C (f : Family) : Family := fun j n => f j (2*n)

def L (f : Family) : Family
  | 0, _ => False
  | j+1, n => f j n

theorem comm (f : Family) : C (L f) = L (C f) := by
  funext j n
  cases j <;> rfl

theorem base (x n : Nat) : Ω x 0 n ↔ n = x := by
  simp only [Ω, Nat.pow_zero, Nat.one_mul, coeff]
  omega

theorem even_row (u : Nat) : C (Ω (2*u)) = Ω u := by
  funext j n
  simp only [C, Ω, Nat.mul_left_comm (3^j) 2 u]
  rw [show 2*n - 2*(3^j*u) = 2*(n-3^j*u) by omega, even_coeff]
  apply propext
  exact and_congr (by omega) Iff.rfl

theorem odd_row (u : Nat) : C (Ω (2*u+1)) = L (Ω (3*u+2)) := by
  funext j n
  apply propext
  cases j with
  | zero =>
      change Ω (2*u+1) 0 (2*n) ↔ False
      rw [base]
      exact iff_false_intro (by intro h; have h' := congrArg (· % 2) h; omega)
  | succ j =>
      simp only [C, L, Ω, Nat.pow_succ, Nat.mul_add, Nat.mul_one,
        Nat.mul_assoc, Nat.mul_left_comm (3^j) 2,
        Nat.mul_left_comm (3^j) 3, Nat.mul_left_comm 3 2]
      have h := three_odd j
      generalize 3^j * u = v
      by_cases h₁ : 2 * (3 * v) + 3^j * 3 ≤ 2*n
      · have h₂ : (2*n - (2*(3*v) + 3^j * 3))%2 = 1 := by omega
        rw [odd_coeff _ _ h₂]
        rw [show (2*n - (2*(3*v)+3^j*3) - 3^j)/2 =
             n - (3*v+3^j*2) by
          have e : 2*n - (2*(3*v)+3^j*3) - 3^j =
             2*(n - (3*v+3^j*2)) := by omega
          rw [e]
          omega]
        exact Iff.intro (fun ⟨_, hv, hc⟩ => ⟨by omega, hc⟩)
          (fun ⟨hv,hc⟩ => ⟨h₁,by omega,hc⟩)
      · have h₂ : ¬ (3*v+3^j*2 ≤ n) := by omega
        simp [h₁, h₂]

def T (x : Nat) : Nat := if x%2 = 0 then x/2 else (3*x+1)/2

def run {α : Type} (f : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => f (run f n x)

theorem run_add {α : Type} (f : α → α) (m n : Nat) (x : α) :
    run f (m+n) x = run f n (run f m x) := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg f ih

def Q (x : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => Q x n + run T n x % 2

theorem step (x : Nat) :
    C (Ω x) = run L (x%2) (Ω (T x)) := by
  by_cases h : x%2 = 0
  · rw [h, show T x = x/2 by simp [T,h]]
    exact (congrArg (fun y => C (Ω y)) (show x = 2*(x/2) by omega)).trans
      (even_row _)
  · have h₁ : x%2=1 := by omega
    rw [h₁, show T x = 3*(x/2)+2 by simp only [T, ite_eq_right h]; omega]
    exact (congrArg (fun y => C (Ω y)) (show x = 2*(x/2)+1 by omega)).trans
      (odd_row _)

theorem comm_run (f : Family) (b : Nat) :
    C (run L b f) = run L b (C f) := by
  induction b with
  | zero => rfl
  | succ b ih =>
      rw [run, comm, ih]
      rfl

theorem orbit (x t : Nat) :
    run C t (Ω x) = run L (Q x t) (Ω (run T t x)) := by
  induction t with
  | zero => rfl
  | succ t ih =>
      rw [run, ih, comm_run, step, Q, Nat.add_comm, run_add]
      rfl

theorem leading (x b n : Nat) :
    run L b (Ω x) b n ↔ n=x := by
  induction b with
  | zero => exact base _ _
  | succ b ih => exact ih

theorem below (x b n j : Nat) (h : j < b) :
    ¬ run L b (Ω x) j n := by
  induction b generalizing j with
  | zero => omega
  | succ b ih =>
      cases j with
      | zero => exact id
      | succ j => exact ih j (by omega)

theorem separate (x y b d : Nat) :
    run L b (Ω x) = run L d (Ω y) ↔ b=d ∧ x=y := by
  constructor
  · intro h
    have hb := (leading x b x).mpr rfl
    have hd := (leading y d y).mpr rfl
    by_cases lt : b < d
    · rw [h] at hb
      exact False.elim (below _ _ _ _ lt hb)
    by_cases gt : d < b
    · rw [← h] at hd
      exact False.elim (below _ _ _ _ gt hd)
    obtain rfl : b = d := by omega
    rw [h] at hb
    exact ⟨rfl, (leading _ _ _).mp hb⟩
  · rintro ⟨rfl,rfl⟩
    rfl

theorem monomial (x y s t b d : Nat) :
    run L b (run C s (Ω x)) = run L d (run C t (Ω y)) ↔
    Q x s+b = Q y t+d ∧ run T s x = run T t y := by
  rw [orbit, orbit, ← run_add, ← run_add, separate]

theorem collision (x y : Nat) :
    (∃ s t b d, run L b (run C s (Ω x)) = run L d (run C t (Ω y))) ↔
    (∃ s t, run T s x = run T t y) := by
  constructor
  · rintro ⟨s,t,b,d,h⟩
    exact ⟨s,t, ((monomial _ _ _ _ _ _).mp h).2⟩
  · rintro ⟨s,t,h⟩
    exact ⟨s,t,Q y t, Q x s, (monomial _ _ _ _ _ _).mpr ⟨Nat.add_comm _ _,h⟩⟩

theorem returns (x : Nat) :
    (∃ s t b, s<t ∧ run C t (Ω x) = run L b (run C s (Ω x))) ↔
    (∃ s t, s<t ∧ run T t x = run T s x) := by
  constructor
  · rintro ⟨s,t,b,h,e⟩
    exact ⟨s,t,h,((monomial x x t s 0 b).mp e).2⟩
  · rintro ⟨s,t,h,e⟩
    have mono : Q x s ≤ Q x t := by
      clear e
      induction t with
      | zero => omega
      | succ t ih =>
        rw [Q]
        by_cases g : s<t
        · have := ih g
          omega
        · obtain rfl : s=t := by omega
          omega
    exact ⟨s,t,Q x t - Q x s,h,(monomial x x t s 0 _).mpr ⟨by omega,e⟩⟩

theorem hits_one (x : Nat) :
    (∃ t, run C (t+2) (Ω x) = L (run C t (Ω x))) ↔
    (∃ t, run T t x = 1) := by
  constructor
  · rintro ⟨t,h⟩
    have ⟨d,e⟩ := (monomial x x (t+2) t 0 1).mp h
    simp only [Q, run, Nat.add_zero] at d e
    have hp : run T t x = 1 ∨ T (run T t x) = 1 := by
      generalize run T t x = y at d e ⊢
      by_cases h₁ : y%2 = 0 <;> by_cases h₂ : T y %2 = 0
      all_goals
        rw [T] at e
        simp only [h₂, ↓reduceIte] at e
        simp only [T, h₁, ↓reduceIte] at d e h₂ ⊢
        omega
    rcases hp with a|a
    · exact ⟨t,by exact a⟩
    · exact ⟨t+1,by exact a⟩
  · rintro ⟨t,h⟩
    refine ⟨t,(monomial x x (t+2) t 0 1).mpr ?_⟩
    simp [Q,run,h,T]

#print axioms orbit
#print axioms monomial
#print axioms collision
#print axioms returns
#print axioms hits_one
end CartierTower
