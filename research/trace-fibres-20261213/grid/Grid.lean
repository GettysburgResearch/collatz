import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.ModEq

/-! Finite charged edges and the opposite, residue-based packing for 3x+d. -/
namespace TraceGrid

variable {α β : Type*} [DecidableEq β]

def faults (s : Finset α) (next : α → α) (f : α → β) (q : α → ℕ) : Finset α :=
  s.filter fun i => f i ≠ f (next i) ∨ q i ≠ q (next i) + 1

theorem charge (s : Finset α) (next : α → α) (f : α → β) (q : α → ℕ)
    (closed : ∀ i ∈ s, next i ∈ s) :
    (s.image f).card ≤ (faults s next f q).card := by
  apply le_trans _ (Finset.card_image_le (s := faults s next f q) (f := f))
  apply Finset.card_le_card
  intro y hy
  obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
  let fibre := s.filter (fun i => f i = f x)
  have hne : fibre.Nonempty := ⟨x, Finset.mem_filter.mpr ⟨hx, rfl⟩⟩
  obtain ⟨i, hi, hlo⟩ := Finset.exists_min_image fibre q hne
  obtain ⟨his, he⟩ := Finset.mem_filter.mp hi
  refine Finset.mem_image.mpr ⟨i, Finset.mem_filter.mpr ⟨his, ?_⟩, he⟩
  by_cases h : f i = f (next i)
  · have hle := hlo (next i) (Finset.mem_filter.mpr ⟨closed i his, h.symm.trans he⟩)
    exact Or.inr (by omega)
  · exact Or.inl h

def step (d a : ℕ) : ℕ := if a % 2 = 0 then a/2 else (3*a+d)/2
def pos (d a : ℕ) : ℕ → ℕ
  | 0 => a
  | t+1 => step d (pos d a t)
def grade (d a : ℕ) : ℕ → ℕ
  | 0 => 0
  | t+1 => grade d a t + (pos d a t % 2)

theorem residue (d a t : ℕ) (hd : d % 2 = 1) :
    2^t * pos d a t ≡ 3^grade d a t * a [MOD d] := by
  induction t with
  | zero => simp [pos, grade, Nat.ModEq]
  | succ t ih =>
    have e : 2 * pos d a (t+1) ≡ 3^(pos d a t % 2) * pos d a t [MOD d] := by
      rw [pos, step]
      split
      · next h => rw [h, pow_zero, one_mul, show 2 * (pos d a t / 2) = pos d a t by omega]
      · next h =>
        rw [show pos d a t % 2 = 1 by omega, pow_one,
            show 2 * ((3 * pos d a t + d) / 2) = 3 * pos d a t + d by omega]
        exact Nat.modEq_iff_dvd.mpr (by simp)
    rw [grade, pow_succ, mul_assoc, pow_add]
    apply (e.mul_left (2^t)).trans
    rw [mul_left_comm, mul_comm (3 ^ grade d a t), mul_assoc]
    exact ih.mul_left _

theorem fixedGrade {d a b t : ℕ} (hd : d % 2 = 1) (h3 : Nat.Coprime d 3)
    (ha : a < d) (hb : b < d) (hx : pos d a t = pos d b t)
    (hq : grade d a t = grade d b t) : a = b := by
  have e := (residue d a t hd).symm
  rw [hx, hq] at e
  exact (Nat.ModEq.cancel_left_of_coprime (h3.pow_right _)
    (e.trans (residue d b t hd))).eq_of_lt_of_lt ha hb

#print axioms charge
#print axioms residue
#print axioms fixedGrade
end TraceGrid
