import Std

/-!
Finite pressure inequality and a conditional criterion for the positive shortcut map.
All sums use exact nonnegative integer weights. No analytic or density inputs.
-/
namespace HankelPressure

def T (x : Nat) := if x % 2 = 0 then x / 2 else (3*x+1)/2

def run : Nat → Nat → Nat
  | 0, x => x
  | t+1, x => run t (T x)

theorem step_bounds (x : Nat) (hx : 0 < x) : 0 < T x ∧ T x ≤ 2*x := by
  unfold T
  split <;> omega

theorem run_pos (t x : Nat) (hx : 0 < x) : 0 < run t x := by
  induction t generalizing x with
  | zero => exact hx
  | succ t ih => exact ih _ (step_bounds x hx).1

theorem run_next (t x : Nat) : run (t+1) x = T (run t x) := by
  induction t generalizing x with
  | zero => rfl
  | succ t ih => exact ih (T x)

def live (t x : Nat) := 2 < run t x
instance (t x : Nat) : Decidable (live t x) := by unfold live; infer_instance

theorem live_prev {t x : Nat} (h : live (t+1) x) : live t x := by
  unfold live at *
  rw [run_next] at h
  unfold T at h
  split at h <;> omega

theorem live_mono {s t x : Nat} (hst : s ≤ t) (h : live t x) : live s x := by
  induction t with
  | zero =>
    obtain rfl : s = 0 := by omega
    exact h
  | succ t ih =>
    by_cases e : s = t+1
    · exact e.symm ▸ h
    exact ih (by omega) (live_prev h)

def total (g : Nat → Nat) : Nat → Nat
  | 0 => 0
  | r+1 => total g r + g (r+1)

theorem total_mono {g h : Nat → Nat} {r : Nat}
    (le : ∀ i, 0 < i → i ≤ r → g i ≤ h i) : total g r ≤ total h r := by
  induction r with
  | zero => exact Nat.le_refl _
  | succ r ih =>
    exact Nat.add_le_add (ih fun i hi hr => le i hi (by omega)) (le _ (by omega) (by omega))

theorem total_congr {g h : Nat → Nat} {r : Nat}
    (eq : ∀ i, 0 < i → i ≤ r → g i = h i) : total g r = total h r :=
  Nat.le_antisymm (total_mono fun i hi hr => Nat.le_of_eq (eq i hi hr))
    (total_mono fun i hi hr => Nat.le_of_eq (eq i hi hr).symm)

theorem add_total (g h : Nat → Nat) (r : Nat) :
    total (fun i => g i + h i) r = total g r + total h r := by
  induction r with
  | zero => rfl
  | succ r ih => simp only [total, ih]; omega

theorem mul_total (c : Nat) (g : Nat → Nat) (r : Nat) :
    total (fun i => c * g i) r = c * total g r := by
  induction r with
  | zero => exact (Nat.mul_zero _).symm
  | succ r ih => simp only [total, ih, Nat.mul_add]

theorem tot_zero (r : Nat) : total (fun _ => 0) r = 0 := by
  induction r with
  | zero => rfl
  | succ r ih => simp [total, ih]

theorem swap (g : Nat → Nat → Nat) (r s : Nat) :
    total (fun i => total (g i) s) r =
    total (fun j => total (fun i => g i j) r) s := by
  induction r with
  | zero => exact (tot_zero s).symm
  | succ r ih => simp only [total,ih,add_total]

theorem singleton (q a r : Nat) :
    total (fun i => if i = q then a else 0) r =
      if 0 < q ∧ q ≤ r then a else 0 := by
  induction r with
  | zero => simp [total]; omega
  | succ r ih => rw [total, ih]; split <;> split <;> split <;> omega

def charge (r : Nat) (w : Nat → Nat) (y : Nat) :=
  total (fun x => if y = T x then w x else 0) r

def weight (t : Nat) (w : Nat → Nat) (x : Nat) := if live t x then w x else 0

def mass (r t : Nat) (w : Nat → Nat) := total (weight t w) r

theorem pull (r t : Nat) (w : Nat → Nat) :
    mass r (t+1) w = mass (2*r) t (charge r w) := by
  let g := fun x y => if y = T x then weight (t+1) w x else 0
  have h : mass r (t+1) w = total (fun x => total (g x) (2*r)) r := by
    apply total_congr
    intro x hx hr
    dsimp [g]
    rw [singleton, if_pos]
    obtain ⟨a,b⟩ := step_bounds _ hx
    omega
  rw [h, swap]
  apply total_congr
  intro y _ _
  unfold weight charge
  split
  · rename_i hy
    apply total_congr
    intro x _ _
    by_cases e : y = T x
    · subst y
      have hh : live (t+1) x := hy
      simp [g,weight,hh]
    · simp [g,e]
  · rename_i hy
    rw [← tot_zero r]
    apply total_congr
    intro x _ _
    by_cases e : y = T x
    · subst y
      have hh : ¬ live (t+1) x := hy
      simp [g,weight,hh]
    · simp [g,e]
def trit (w : Nat → Nat) (y : Nat) := if y % 3 = 2 then w y else 0

def err (r : Nat) (w : Nat → Nat) (y : Nat) :=
  1000 * charge r w y - (354 * w y + 1843 * trit w y)

theorem finite_pressure (r t : Nat) (w : Nat → Nat)
    (supp : ∀ y, r < y → w y = 0) :
    1000 * mass r (t+1) w ≤
      354 * mass r t w + 1843 * mass r t (trit w) + mass (2*r) t (err r w) := by
  have ext (v : Nat → Nat) (hv : ∀ y, r < y → v y = 0) (s : Nat) :
      mass (r+s) t v = mass r t v := by
    induction s with
    | zero => rfl
    | succ s ih =>
      change mass (r+s) t v + weight t v (r+s+1) = _
      rw [ih]
      simp [weight, hv (r+s+1) (by omega)]
  have eh : ∀ y, r < y → trit w y = 0 := by
    intro y hy
    simp [trit, supp y hy]
  rw [pull, show 2*r = r+r by omega, ← ext w supp r, ← ext (trit w) eh r]
  unfold mass
  rw [← mul_total, ← mul_total, ← mul_total, ← add_total, ← add_total]
  apply total_mono
  intro i _ _
  simp only [weight,err]
  split <;> omega

def good (r x t : Nat) (w : Nat → Nat) : Prop :=
  1843 * (20 * mass r t (trit w) - 7 * mass r t w) +
    20 * mass (2*r) t (err r w) < 19 * w x

theorem drops {r x t : Nat} {w : Nat → Nat}
    (supp : ∀ y, r < y → w y = 0) (hx : 0 < x) (hr : x ≤ r)
    (hl : live t x) (hg : good r x t w) :
    mass r (t+1) w < mass r t w := by
  have hw : w x ≤ mass r t w := by
    have h := singleton x (w x) r
    rw [if_pos ⟨hx,hr⟩] at h
    rw [← h]
    apply total_mono
    intro i _ _
    by_cases e : i = x
    · subst i
      simp [weight,hl]
    · simp [e]
  have hu := finite_pressure r t w supp
  unfold good at hg
  omega

theorem mass_mono (r : Nat) {s t : Nat} (w : Nat → Nat) (hst : s ≤ t) :
    mass r t w ≤ mass r s w := by
  apply total_mono
  intro x _ _
  unfold weight
  by_cases e : live t x
  · simp [e, live_mono hst e]
  · simp [e]

def Reaches (x : Nat) := ∃ t, run t x = 1

theorem reaches_of_good {r x : Nat} {w : Nat → Nat}
    (supp : ∀ y, r < y → w y = 0) (hx : 0 < x) (hr : x ≤ r)
    (hg : ∀ s, ∃ t, s ≤ t ∧ good r x t w) :
    Reaches x := by
  apply Classical.byContradiction
  intro h
  have hl (t : Nat) : live t x := by
    have hp := run_pos t x hx
    have n1 : run t x ≠ 1 := fun e => h ⟨t,e⟩
    have n2 : run t x ≠ 2 := by
      intro e
      apply h
      refine ⟨t+1, ?_⟩
      rw [run_next,e]
      rfl
    unfold live
    omega
  have hp (n : Nat) : ∃ s, mass r s w + n ≤ mass r 0 w := by
    induction n with
    | zero => exact ⟨0, Nat.le_refl _⟩
    | succ n ih =>
      obtain ⟨s,hs⟩ := ih
      obtain ⟨t,ht,ht'⟩ := hg s
      have hm := mass_mono r w ht
      have hd := drops supp hx hr (hl t) ht'
      exact ⟨t+1, by omega⟩
  obtain ⟨s,hs⟩ := hp (mass r 0 w + 1)
  omega

/-- One fixed finite budget per queried input. The goodness hypothesis is open. -/
def Test := ∀ x : Nat, 0 < x → ∃ (r : Nat) (w : Nat → Nat),
  x ≤ r ∧ (∀ y, r < y → w y = 0) ∧ ∀ s, ∃ t, s ≤ t ∧ good r x t w

theorem pressure_reduction (h : Test) : ∀ x, 0 < x → Reaches x := by
  intro x hx
  obtain ⟨r,w,hr,hs,hg⟩ := h x hx
  exact reaches_of_good hs hx hr hg

#print axioms finite_pressure
#print axioms pressure_reduction
end HankelPressure
