import Std

/-!
Infinite conditions and finite cuts for PERSISTENCE.md. The state
space is the ordinary naturals with the shortcut map. No assumption
about termination is needed for the terminal-root identity.
-/

namespace IntegralOrbits.Persistence

def T (x : Nat) : Nat := if x % 2 = 0 then x / 2 else (3*x+1)/2

def orbit (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => orbit (T x) n

def oddCount (x : Nat) : Nat → Int
  | 0 => 0
  | n+1 => Int.ofNat (x % 2) + oddCount (T x) n

def U (x n : Nat) : Int := 2*oddCount x n - n
def D (x n : Nat) : Int := 22*(n : Int) - 35*oddCount x n

def Persistent (x : Nat) : Prop := ∀ n > 0, 0 < U x n
def Alive (x h : Nat) : Prop := ∀ n, -(h : Int) < U x n
def Terminal (x : Nat) : Prop := ∀ n, D x n ≤ 0

def FirstMaximum (x t : Nat) : Prop :=
  (∀ i < t, D x i < D x t) ∧ (∀ i, D x i ≤ D x t)

def Strict (x t : Nat) : Prop := ∀ i < t, D x i < D x t

theorem odd_add (x n m : Nat) :
    oddCount x (n+m) = oddCount x n + oddCount (orbit x n) m := by
  induction n generalizing x with
  | zero => simp [oddCount,orbit]
  | succ n ih =>
    rw [Nat.succ_add, oddCount, oddCount, orbit, ih]
    omega

theorem U_add (x n m : Nat) : U x (n+m) = U x n + U (orbit x n) m := by
  unfold U
  rw [odd_add]
  omega

theorem D_add (x n m : Nat) : D x (n+m) = D x n + D (orbit x n) m := by
  unfold D
  rw [odd_add]
  omega

theorem first_max_iff (x t : Nat) :
    FirstMaximum x t ↔ Strict x t ∧ Terminal (orbit x t) := by
  constructor
  · intro h
    refine ⟨h.1,fun n => ?_⟩
    have := h.2 (t+n)
    rw [D_add] at this
    omega
  · rintro ⟨hl,hr⟩
    refine ⟨hl,fun i => ?_⟩
    by_cases h : i < t
    · exact Int.le_of_lt (hl i h)
    have hi : i = t+(i-t) := by omega
    rw [hi,D_add]
    have := hr (i-t)
    omega

theorem unique {x t u : Nat}
    (ht : FirstMaximum x t) (hu : FirstMaximum x u) : t = u := by
  by_cases h : t < u
  · have := hu.1 t h
    have := ht.2 u
    omega
  by_cases h' : u < t
  · have := ht.1 u h'
    have := hu.2 t
    omega
  omega

theorem terminal_positive {x : Nat} (h : Terminal x) : Persistent x := by
  intro n hn
  have := h n
  unfold U
  unfold D at this
  omega

theorem cut_iff {x t : Nat} (ht : FirstMaximum x t) :
    Persistent x ↔ ∀ i, 0 < i → i ≤ t → 0 < U x i := by
  refine ⟨fun h i hi _ => h i hi,?_⟩
  intro hp n hn
  by_cases h : n ≤ t
  · exact hp n hn h
  have hu := terminal_positive ((first_max_iff x t).mp ht).2 (n-t) (by omega)
  have hl : 0 ≤ U x t := by
    by_cases ht0 : t = 0
    · simp [ht0,U,oddCount]
    exact Int.le_of_lt (hp t (by omega) (by omega))
  rw [show n = t+(n-t) by omega,U_add]
  omega

theorem one_future : ∀ n, 0 ≤ U 1 n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n < 2
    · have : n = 0 ∨ n = 1 := by omega
      rcases this with rfl|rfl <;> decide
    have hp := ih (n-2) (by omega)
    rw [show n = 2+(n-2) by omega,U_add]
    change 0 ≤ 0 + U 1 (n-2)
    omega

theorem standard_iff {x t : Nat} (ht : 0 < t) (he : orbit x t = 1) :
    Persistent x ↔ ∀ i, 0 < i → i ≤ t → 0 < U x i := by
  refine ⟨fun h i hi _ => h i hi,?_⟩
  intro hp n hn
  by_cases h : n ≤ t
  · exact hp n hn h
  have hl := hp t ht (by omega)
  have hu := one_future (n-t)
  rw [show n = t+(n-t) by omega,U_add,he]
  omega

theorem alive_step (x h : Nat) :
    Alive x (h+1) ↔ if x%2=0 then Alive (T x) h else Alive (T x) (h+2) := by
  have hs : ∀ n, U x (n+1) = 2*(↑(x%2) : Int)-1 + U (T x) n := by
    intro n
    simp [U,oddCount]
    omega
  have hzero : U x 0 = 0 := rfl
  split
  · constructor
    · intro hv n
      have := hv (n+1)
      rw [hs] at this
      omega
    · rintro hv (_|n)
      · omega
      have := hv n
      rw [hs]
      omega
  · constructor
    · intro hv n
      have := hv (n+1)
      rw [hs] at this
      omega
    · rintro hv (_|n)
      · omega
      have := hv n
      rw [hs]
      omega

theorem persistent_step (x : Nat) :
    Persistent x ↔ x%2=1 ∧ Alive (T x) 1 := by
  have hs : ∀ n, U x (n+1) = 2*(↑(x%2) : Int)-1 + U (T x) n := by
    intro n
    simp [U,oddCount]
    omega
  constructor
  · intro h
    have he := h 1 (by decide)
    rw [hs 0,show U (T x) 0 = 0 from rfl] at he
    refine ⟨by omega,fun n => ?_⟩
    have := h (n+1) (by omega)
    rw [hs] at this
    omega
  · rintro ⟨he,h⟩ (_|n) hn
    · omega
    rw [hs]
    have := h n
    omega

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1600000 in
theorem twenty_seven : Persistent 27 := by
  apply (standard_iff (x:=27) (t:=70) (by decide) (by decide)).mpr
  intro i hi hi'
  have hu : ∀ j : Fin 71, 0 < j.val → 0 < U 27 j.val := by decide
  exact hu ⟨i,by omega⟩ hi

#print axioms first_max_iff
#print axioms cut_iff
#print axioms standard_iff
#print axioms alive_step
#print axioms persistent_step
#print axioms twenty_seven

end IntegralOrbits.Persistence
