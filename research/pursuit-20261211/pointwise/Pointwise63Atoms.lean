import Std
/-!
The exact finite reverse tree for the shortcut harmonic differences.
U_n(y) is kept scaled by 2^n. All entries in the discrepancy recursion
are integral, even for the transition from depth zero to depth one.
-/
namespace Pointwise63.Atoms

def T (x : Nat) := if x%2 = 0 then x/2 else (3*x+1)/2

def run (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => T (run x n)

def odds (x : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => odds x n + run x n % 2

def parent (y : Nat) := (2*y-1)/3

theorem inverse (x y : Nat) :
    T x = y ↔ x = 2*y ∨ y%3 = 2 ∧ x = parent y := by
  unfold T parent
  split <;> omega

def sources : Nat → Nat → List Nat
  | 0, y => [y]
  | n+1, y => sources n (2*y) ++ (if y%3 = 2 then sources n (parent y) else [])

theorem source_iff (x y n : Nat) : x ∈ sources n y ↔ run x n = y := by
  induction n generalizing y with
  | zero => simp [sources, run]
  | succ n ih =>
    rw [sources,List.mem_append,run,inverse,ih]
    split <;> simp_all

theorem unique_sources (n y : Nat) : (sources n y).Nodup := by
  induction n generalizing y with
  | zero => simp [sources]
  | succ n ih =>
    rw [sources]
    split
    next h =>
      refine List.nodup_append.mpr ⟨ih _,ih _,?_⟩
      intro a ha b hb e
      rw [source_iff,e] at ha
      rw [source_iff] at hb
      unfold parent at hb
      omega
    next _ =>
      rw [List.append_nil]
      exact ih _

def pull (w : Nat → Int) : Nat → Nat → Int
  | 0, y => w y
  | n+1, y => pull w n (2*y) +
      (if y%3 = 2 then 3 * pull w n (parent y) else 0)

def term (w : Nat → Int) (n x : Nat) : Int := 3^odds x n * w x

theorem scaled_sum (s : List Nat) (u v : Nat → Int) (c : Int)
    (h : ∀ x ∈ s, u x = c * v x) :
    (s.map u).sum = c * (s.map v).sum := by
  induction s with
  | nil => simp
  | cons x s ih =>
    simp only [List.map_cons,List.sum_cons,Int.mul_add]
    rw [h x (by simp),ih (fun y hy => h y (by simp [hy]))]

theorem pull_tree (w : Nat → Int) (n y : Nat) :
    pull w n y = ((sources n y).map (term w n)).sum := by
  induction n generalizing y with
  | zero => simp [pull,sources,term,odds]
  | succ n ih =>
    have a : ((sources n (2*y)).map (term w (n+1))).sum =
        1 * ((sources n (2*y)).map (term w n)).sum := by
      apply scaled_sum
      intro x hx
      rw [source_iff] at hx
      simp [term,odds,hx]
    rw [sources,List.map_append,List.sum_append,a,Int.one_mul,pull,ih]
    split
    next h =>
      rw [ih]
      congr 1
      symm
      apply scaled_sum
      intro x hx
      rw [source_iff] at hx
      have odd : run x n % 2 = 1 := by unfold parent at hx; omega
      rw [term,odds,odd,Int.pow_succ,term]
      ac_rfl
    next _ => simp

def K (n y : Nat) := pull (fun _ => 1) n y

def discrepancy (y : Nat) : Int := if y%3 = 2 then 2 else -1

theorem initial (y : Nat) : K 1 y - 2*K 0 y = discrepancy y := by
  simp only [K,pull,discrepancy]
  split <;> decide

theorem difference (n y : Nat) :
    K (n+1) y - 2*K n y = pull discrepancy n y := by
  induction n generalizing y with
  | zero => exact initial y
  | succ n ih =>
    have a := ih (2*y)
    have b := ih (parent y)
    unfold K at *
    rw [pull.eq_2 (fun _ => 1) y (n+1),pull.eq_2 (fun _ => 1) y n,
        pull.eq_2 discrepancy y n]
    split <;> omega

/-- Cleared numerator of (U_{n+1}(y) - U_n(y)) / y,
    with denominator 2^(n+1) y. -/
theorem difference_tree (n y : Nat) :
    K (n+1) y - 2*K n y =
    ((sources n y).map (fun x => (3:Int)^odds x n * discrepancy x)).sum := by
  rw [difference,pull_tree]
  rfl

/-- Doubling two letters of the initial discrepancy cycles modulo
    three. The geometric sum collapses to d_S on each odd argument. -/
def odd_discrepancy (y : Nat) : Int := (y%3:Int)-1

theorem collapse_two (y : Nat) :
    3 * odd_discrepancy y = 2 * discrepancy y + discrepancy (2*y) := by
  unfold odd_discrepancy discrepancy
  split <;> split <;> omega

end Pointwise63.Atoms

#print axioms Pointwise63.Atoms.source_iff
#print axioms Pointwise63.Atoms.unique_sources
#print axioms Pointwise63.Atoms.pull_tree
#print axioms Pointwise63.Atoms.difference_tree
#print axioms Pointwise63.Atoms.collapse_two
