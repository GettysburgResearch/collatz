import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
Unnormalized mass update, odd reflection and the homogeneous solution.
Multiplying the mass and sign expectations at date t by 4^t removes
all denominators. This checks the deterministic identities of
REFLECTION §4 on the whole integer lattice.
-/
namespace SharedProbe
abbrev Field2 := ℤ → ℤ → ℤ

def above (F : Field2) : Field2 := fun i j => if i < j then F i j else 0
def reflect (F : Field2) : Field2 := fun i j => above F i j - above F j i

def evolve (M R : Field2) : Field2 := fun i j =>
  (M i j + R i j) + (M (i-1) j - R (i-1) j) +
  (M i (j-1) - R i (j-1)) + (M (i-1) (j-1) + R (i-1) (j-1))

theorem swapped (M : Field2) (i j : ℤ) :
    reflect M i j = -reflect M j i := by unfold reflect; ring

theorem evolve_swapped (M R : Field2) (i j : ℤ) :
    evolve (reflect M) (reflect R) i j = -evolve (reflect M) (reflect R) j i := by
  have hh (F : Field2) (t u : ℤ) := swapped F t u
  unfold evolve
  linear_combination
    hh M i j + hh R i j + hh M (i-1) j - hh R (i-1) j +
    hh M i (j-1) - hh R i (j-1) + hh M (i-1) (j-1) + hh R (i-1) (j-1)

theorem upper (M R : Field2) {i j : ℤ} (h : i < j) :
    reflect (evolve (above M) (above R)) i j =
      evolve (reflect M) (reflect R) i j := by
  have eq (F : Field2) {t u : ℤ} (ht : t ≤ u) : reflect F t u = above F t u := by
    unfold reflect
    rw [show above F u t = 0 from ite_eq_right (by omega)]
    ring
  rw [eq _ (le_of_lt h), show above (evolve (above M) (above R)) i j =
    evolve (above M) (above R) i j from ite_eq_left h]
  unfold evolve
  rw [eq M (le_of_lt h), eq R (le_of_lt h),
      eq M (show i-1 ≤ j from by omega), eq R (show i-1 ≤ j from by omega),
      eq M (show i ≤ j-1 from by omega), eq R (show i ≤ j-1 from by omega),
      eq M (show i-1 ≤ j-1 from by omega), eq R (show i-1 ≤ j-1 from by omega)]

theorem reflection (M R : Field2) :
    reflect (evolve (above M) (above R)) = evolve (reflect M) (reflect R) := by
  funext i j
  rcases lt_trichotomy i j with h|h|h
  · exact upper M R h
  · subst j
    have a := evolve_swapped M R i i
    have b := swapped (evolve (above M) (above R)) i i
    omega
  · rw [swapped, evolve_swapped, upper M R h]

def bin : ℕ → ℤ → ℤ
  | 0, i => if i = 0 then 1 else 0
  | n+1, i => bin n i + bin n (i-1)

def det (h : ℤ) (n : ℕ) : Field2 := fun i j =>
  bin n i * bin n (j-h) - bin n j * bin n (i-h)

theorem det_step (h : ℤ) (n : ℕ) :
    det h (n+1) = evolve (det h n) (fun _ _ => 0) := by
  funext i j
  simp only [det, evolve, bin, show j - 1 - h = j - h - 1 by ring,
     show i - 1 - h = i - h - 1 by ring]
  ring

def source (h : ℤ) : Field2 := fun i j => if i = 0 ∧ j = h then 1 else 0
def killed (h : ℤ) : ℕ → Field2
  | 0 => above (source h)
  | n+1 => above (evolve (killed h n) (fun _ _ => 0))

theorem killed_eq (h : ℤ) (hp : 0 < h) (n : ℕ) :
    reflect (killed h n) = det h n ∧ above (killed h n) = killed h n := by
  have idem (F : Field2) : above (above F) = above F := by
    funext i j; unfold above; split <;> rfl
  induction n with
  | zero =>
    refine ⟨?_, idem _⟩
    funext i j
    simp [reflect, killed, above, source, det, bin, sub_eq_zero]
    split_ifs <;> first | ring1 | omega
  | succ n ih =>
    refine ⟨?_, idem _⟩
    have he : above (fun _ _ => 0) = (fun _ _ => 0) := by funext i j; simp [above]
    have hr : reflect (fun _ _ => 0) = (fun _ _ => 0) := by funext i j; simp [reflect, he]
    have hw := reflection (killed h n) (fun _ _ => 0)
    rw [he, hr, ih.1, ih.2] at hw
    unfold killed reflect
    rw [idem, det_step]
    exact hw

#print axioms reflection
#print axioms killed_eq
end SharedProbe
