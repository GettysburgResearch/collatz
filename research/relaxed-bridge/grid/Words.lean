import Slots

/-!
Three presentations of the same positive paths. `Path` uses the affine
slot identities. `Choices` uses ordinary and edited shortcuts. `Relaxed`
uses individual multiplications and exact divisions, remembering how
many consecutive multiplications have already been used. A nonempty
word must finish with a division in each presentation.
-/
namespace CapThree
set_option autoImplicit false

def U (x : Nat) := 3*x+1
def T (x : Nat) := if x % 2 = 0 then x/2 else (3*x+1)/2

inductive Choices : Nat → Nat → Prop where
  | done {x} : 0 < x → Choices x x
  | ordinary {x y} : 0 < x → Choices (T x) y → Choices x y
  | edited {x y} : 0 < x → Choices (9*T x+2) y → Choices x y

/-- The third argument is the current run length, initially zero.
A division resets it. No fourth consecutive multiplication is available.
Every constructor requires positivity of the current state. -/
inductive Relaxed : Nat → Nat → Nat → Prop where
  | done {x} : 0 < x → Relaxed x x 0
  | mul {x y k} : 0 < x → k < 3 → Relaxed (U x) y (k+1) → Relaxed x y k
  | div {x y k} : 0 < x → k ≤ 3 → x % 2 = 0 → Relaxed (x/2) y 0 → Relaxed x y k

theorem T_pos {x : Nat} (hx : 0 < x) : 0 < T x := by
  unfold T
  split <;> omega

theorem slot_cases {x y k : Nat} (hk : k ≤ 3) (he : 4*y+1 = 3^k*(2*x+1)) :
    y = T x ∨ y = 9*T x+2 := by
  have : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by omega
  rcases this with rfl | rfl | rfl | rfl <;>
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at he <;> unfold T <;> split <;> omega

theorem Path.toChoices {x y : Nat} (h : Path x y) (hx : 0 < x) : Choices x y := by
  induction h with
  | refl => exact .done hx
  | step hk he _ ih =>
    rcases slot_cases hk he with rfl | rfl
    · exact .ordinary hx (ih (T_pos hx))
    · exact .edited hx (ih (by omega))

theorem Choices.toRelaxed {x y : Nat} (h : Choices x y) : Relaxed x y 0 := by
  induction h with
  | done hx => exact .done hx
  | @ordinary x y hx _ ih =>
    unfold T at ih
    split at ih
    · exact .div hx (by decide) ‹_› ih
    · exact .mul hx (by decide) (.div (by unfold U; omega) (by decide) (by unfold U; omega) ih)
  | @edited x y hx _ ih =>
    unfold T at ih
    split at ih
    · have he : 9*(x/2)+2 = U (U x)/2 := by unfold U; omega
      rw [he] at ih
      exact .mul hx (by decide)
        (.mul (by unfold U; omega) (by decide)
          (.div (by unfold U; omega) (by decide) (by unfold U; omega) ih))
    · have he : 9*((3*x+1)/2)+2 = U (U (U x))/2 := by unfold U; omega
      rw [he] at ih
      exact .mul hx (by decide)
        (.mul (by unfold U; omega) (by decide)
          (.mul (by unfold U; omega) (by decide)
            (.div (by unfold U; omega) (by decide) (by unfold U; omega) ih)))

theorem Path.toRelaxed {x y : Nat} (h : Path x y) (hx : 0 < x) :
    Relaxed x y 0 := (h.toChoices hx).toRelaxed

theorem Relaxed.positive {x y k : Nat} (h : Relaxed x y k) : 0 < x ∧ 0 < y ∧ k ≤ 3 := by
  induction h with
  | done hx => exact ⟨hx, hx, Nat.zero_le _⟩
  | mul hx hk _ ih => exact ⟨hx, ih.2.1, Nat.le_of_lt hk⟩
  | div hx hk _ _ ih => exact ⟨hx, ih.2.1, hk⟩

-- At run length k we recover the state w preceding the run from
-- 2*x+1 = 3^k*(2*w+1). Closing the run gives exactly one affine slot.
private theorem collect {x y k : Nat} (h : Relaxed x y k) :
    ∀ w, 2*x+1 = 3^k*(2*w+1) → Path w y := by
  induction h with
  | @done x _ =>
    intro w he
    rw [Nat.pow_zero, Nat.one_mul] at he
    have hw : w = x := by omega
    exact hw.symm ▸ Path.refl x
  | @mul x y k _ _ _ ih =>
    intro w he
    apply ih w
    rw [Nat.pow_succ, Nat.mul_comm (3^k), Nat.mul_assoc, ← he]
    unfold U
    omega
  | @div x y k _ hk ha _ ih =>
    intro w he
    exact .step (y:=x/2) hk (by omega) (ih (x/2) (by rw [Nat.pow_zero, Nat.one_mul]))

theorem Relaxed.toPath {x y : Nat} (h : Relaxed x y 0) : Path x y :=
  collect h x (by rw [Nat.pow_zero, Nat.one_mul])

theorem choices_iff {x y : Nat} : Choices x y ↔ 0 < x ∧ Path x y :=
  ⟨fun h => ⟨h.toRelaxed.positive.1, h.toRelaxed.toPath⟩, fun h => h.2.toChoices h.1⟩

theorem relaxed_iff {x y : Nat} : Relaxed x y 0 ↔ 0 < x ∧ Path x y :=
  ⟨fun h => ⟨h.positive.1, h.toPath⟩, fun h => h.2.toRelaxed h.1⟩

end CapThree
