import Std

/-!
The all-prefix obstruction in ORIGINS. This is independent of density results.
Only the implication from the missing exclusion is asserted.
-/
namespace HankelOrigins

def T (x : Nat) := if x % 2 = 0 then x / 2 else (3*x+1)/2
def bit (x : Nat) := if x % 2 = 0 then 0 else 1
def run : Nat → Nat → Nat
  | 0, x => x
  | t+1, x => run t (T x)
def count : Nat → Nat → Nat
  | 0, _ => 0
  | t+1, x => count t (T x) + bit x

def Reaches (x : Nat) := ∃ t, run t x = 1
def Origin (x : Nat) := ∀ t, 6309*t ≤ 10000*count t x

theorem run_add (s t x : Nat) : run (s+t) x = run t (run s x) := by
  induction s generalizing x with
  | zero => simp [run]
  | succ s ih => rw [Nat.succ_add,run,run,ih]

theorem run_pos (s x : Nat) (h : 0 < x) : 0 < run s x := by
  induction s generalizing x with
  | zero => exact h
  | succ s ih =>
    apply ih
    unfold T
    split <;> omega

-- A bounded certificate of descent, with a different stopping time at each x.
def drops (b : Nat) : Nat → Nat → Bool
  | 0, x => decide (x < b)
  | k+1, x => if x < b then true else drops b k (T x)

def band : Nat → Nat → Bool
  | _, 0 => true
  | x, k+1 => drops x 216 x && band (x+1) k

def wide : Nat → Nat → Bool
  | _, 0 => true
  | x, k+1 => band x 256 && wide (x+256) k

theorem drops_sound {b x k : Nat} (h : drops b k x = true) : ∃ s, run s x < b := by
  induction k generalizing x with
  | zero => exact ⟨0,of_decide_eq_true h⟩
  | succ k ih =>
    rw [drops] at h
    split at h
    · exact ⟨0,by rw [run]; assumption⟩
    · obtain ⟨s,hs⟩ := ih h
      exact ⟨s+1,hs⟩

theorem band_sound {x k n : Nat} (h : band x k = true) (lo : x ≤ n) (hi : n < x+k) :
    ∃ s, run s n < n := by
  induction k generalizing x with
  | zero => omega
  | succ k ih =>
    rw [band,Bool.and_eq_true] at h
    by_cases e : x = n
    · subst x; exact drops_sound h.1
    exact ih h.2 (by omega) (by omega)

theorem wide_sound {x k n : Nat} (h : wide x k = true) (lo : x ≤ n) (hi : n < x+256*k) :
    ∃ s, run s n < n := by
  induction k generalizing x with
  | zero => omega
  | succ k ih =>
    rw [wide,Bool.and_eq_true] at h
    by_cases e : n < x+256
    · exact band_sound h.1 lo e
    exact ih h.2 (by omega) (by omega)

set_option exponentiation.threshold 20000
theorem threshold : (3*6657+1)^6309 ≤ 2^10000 * 6657^6309 := by decide +kernel

theorem odd_bound (p q h x : Nat) (hh : 0 < h) (hx : h ≤ x)
    (ht : (3*h+1)^p ≤ 2^q * h^p) : (3*x+1)^p ≤ x^p * 2^q := by
  apply Nat.le_of_mul_le_mul_right _ (Nat.pow_pos (n:=p) hh)
  have h1 : (3*x+1)*h ≤ x*(3*h+1) := by
    rw [Nat.add_mul, Nat.one_mul, Nat.mul_add, Nat.mul_one]
    rw [Nat.mul_assoc 3, ← Nat.mul_assoc x 3, Nat.mul_comm x 3, Nat.mul_assoc]
    exact Nat.add_le_add_left hx _
  calc
    _ = ((3*x+1)*h)^p := (Nat.mul_pow _ _ _).symm
    _ ≤ (x*(3*h+1))^p := Nat.pow_le_pow_left h1 _
    _ = x^p*(3*h+1)^p := Nat.mul_pow _ _ _
    _ ≤ x^p*(2^q*h^p) := Nat.mul_le_mul_left _ ht
    _ = _ := (Nat.mul_assoc _ _ _).symm

theorem one (x : Nat) (hx : 6657 ≤ x) :
    T x ^ 6309 * 2^6309 ≤ x^6309 * 2^(10000*bit x) := by
  rw [← Nat.mul_pow]
  unfold T bit
  split
  · rw [Nat.mul_zero,Nat.pow_zero,Nat.mul_one]
    apply Nat.pow_le_pow_left
    omega
  · rw [Nat.mul_one]
    exact Nat.le_trans (Nat.pow_le_pow_left (by omega : (3*x+1)/2*2 ≤ 3*x+1) _)
      (odd_bound _ _ _ _ (by decide) hx threshold)

theorem combine (z u v a b c d : Nat) (h : z*a ≤ u*c) (h' : u*b ≤ v*d) :
    z*(a*b) ≤ v*(c*d) := by
  calc
    _ = z*a*b := (Nat.mul_assoc _ _ _).symm
    _ ≤ u*c*b := Nat.mul_le_mul_right _ h
    _ = u*b*c := Nat.mul_right_comm _ _ _
    _ ≤ v*d*c := Nat.mul_le_mul_right _ h'
    _ = _ := by rw [Nat.mul_assoc, Nat.mul_comm d c]

theorem many (t x : Nat) (hx : ∀ i, 6657 ≤ run i x) :
    run t x ^ 6309 * 2^(6309*t) ≤ x^6309 * 2^(10000*count t x) := by
  induction t generalizing x with
  | zero => simp [run,count]
  | succ t ih =>
    rw [run,count,Nat.mul_succ,Nat.mul_add,Nat.pow_add,Nat.pow_add]
    exact combine _ _ _ _ _ _ _ (ih (T x) (fun i => hx (i+1))) (one x (hx 0))

theorem origin_of_minimum (x : Nat) (hx : 6657 ≤ x) (h : ∀ t, x ≤ run t x) :
    Origin x := by
  intro t
  apply (Nat.pow_le_pow_iff_right (by decide : 1 < (2:Nat))).mp
  apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (n:=6309) (a:=x) (by omega))
  exact Nat.le_trans (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (h t) _))
    (many t x fun i => Nat.le_trans hx (h i))

theorem reduction_with_certificate (clear : wide 2 26 = true)
    (exclude : ∀ x, 6657 ≤ x → ¬ Origin x) : ∀ x, 0 < x → Reaches x := by
  intro x
  induction x using Nat.strongRecOn with
  | ind x ih =>
    intro hx
    by_cases e : x = 1
    · exact ⟨0,e⟩
    have desc : ∃ s, run s x < x := by
      by_cases hs : x ≤ 6656
      · exact wide_sound clear (by omega) (by omega)
      apply Classical.byContradiction
      intro h
      exact exclude x (by omega) (origin_of_minimum x (by omega) fun t =>
        Nat.le_of_not_gt (fun lt => h ⟨t,lt⟩))
    obtain ⟨s,hs⟩ := desc
    obtain ⟨t,ht⟩ := ih _ hs (run_pos s x hx)
    exact ⟨s+t,by rw [run_add,ht]⟩

set_option maxRecDepth 10000 in
set_option maxHeartbeats 6000000 in
theorem cleared : wide 2 26 = true := by decide +kernel

/-- The only open input here is exclusion of all high odd-density origins. -/
theorem origin_reduction (exclude : ∀ x, 6657 ≤ x → ¬ Origin x) :
    ∀ x, 0 < x → Reaches x :=
  reduction_with_certificate cleared exclude

#print axioms origin_reduction
end HankelOrigins
