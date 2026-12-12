import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Max

/-!
Cutting comparison paths at bounded depth. B and A are the reference
and actual affine offsets with a common denominator t. The proof works
with natural numbers throughout. See COMPETITORS.md §§1–3.
-/
namespace MeetingCut

def energy (b t : ℕ) := if b ≤ 5*t then 49*b^2 else 50*b^2

lemma square {a b : ℕ} (h : a ≤ b) : a^2 ≤ b^2 := Nat.pow_le_pow_left h 2

lemma bounds {b t : ℕ} (l : t ≤ b) (u : b ≤ 7*t) :
    49*t^2 ≤ energy b t ∧ energy b t ≤ 2450*t^2 := by
  have := square l
  have := square u
  unfold energy
  split <;> constructor <;> nlinarith

lemma contract {b b' t g : ℕ} (u : b ≤ 7*t) (v : b' ≤ 7*t)
    (letter : g = 1 ∨ g = 2) (eq : 3*b = t + 2^g*b') :
    2^(2*g) * energy b' t ≤ 8 * energy b t := by
  unfold energy
  rcases letter with rfl|rfl
  · change 3*b = t + 2*b' at eq
    rw [show (2:ℕ)^(2*1) = 4 by decide]
    have := square (show 5*b' ≤ 7*b by omega)
    split <;> split <;> nlinarith
  · change 3*b = t + 4*b' at eq
    rw [show (2:ℕ)^(2*2) = 16 by decide]
    rw [ite_eq_left (show b' ≤ 5*t by omega)]
    split
    · have := square (show 10*b' ≤ 7*b by omega)
      nlinarith
    · have := square (show 7*b' ≤ 5*b by omega)
      nlinarith

/-- Cost of the first n letters starting at the index i. -/
def total (g : ℕ → ℕ) (i : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => total g i n + g (i+n)

structure Reference (g B : ℕ → ℕ) (t q : ℕ) : Prop where
  pos : 0 < t
  range : ∀ j ≤ q, t ≤ B j ∧ B j ≤ 7*t
  letter : ∀ j < q, g j = 1 ∨ g j = 2
  step : ∀ j < q, 3*B j = t + 2^(g j)*B (j+1)

variable {g B h A d : ℕ → ℕ} {t i n q : ℕ}

lemma interval (ref : Reference g B t q) (lim : i+n ≤ q) :
    2^(2*total g i n) ≤ 64 * 8^n := by
  have L : 2^(2*total g i n) * energy (B (i+n)) t ≤ 8^n * energy (B i) t := by
    induction n with
    | zero => simp [total]
    | succ n ih =>
      have e := contract (ref.range (i+n) (by omega)).2 (ref.range (i+n+1) lim).2
        (ref.letter (i+n) (by omega)) (ref.step (i+n) (by omega))
      rw [total, mul_add, pow_add, mul_assoc, pow_succ 8]
      calc
        _ ≤ 2^(2*total g i n) * (8 * energy (B (i+n)) t) := Nat.mul_le_mul_left _ e
        _ = 8 * (2^(2*total g i n) * energy (B (i+n)) t) := by ring
        _ ≤ 8 * (8^n * energy (B i) t) := Nat.mul_le_mul_left _ (ih (by omega))
        _ = _ := by ring
  have u := ref.range i (by omega)
  have v := ref.range (i+n) lim
  have p := ref.pos
  apply Nat.le_of_mul_le_mul_right _ (show 0 < 49*t^2 by positivity)
  calc
    _ ≤ _ := Nat.mul_le_mul_left _ (bounds v.1 v.2).1
    _ ≤ _ := L
    _ ≤ _ := Nat.mul_le_mul_left _ (bounds u.1 u.2).2
    _ ≤ _ := by nlinarith [Nat.zero_le (8^n * t^2)]

lemma scaled_decay {G H : ℕ} (ref : 2^(2*G) ≤ 64 * 8^n)
    (tilt : 32*H ≤ 32*G+n) :
    32^n * 2^H ≤ 8 * 93^n := by
  apply (Nat.pow_le_pow_iff_left (show 32 ≠ 0 by decide)).mp
  calc
    _ = (32^32)^n * 2^(32*H) := by
      rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm n, mul_comm H, pow_mul 32]
    _ ≤ (32^32)^n * 2^(32*G+n) :=
      Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) tilt)
    _ = (32^32)^n * ((2^(2*G))^16 * 2^n) := by
      rw [pow_add, ← pow_mul 2, show 2*G*16 = 32*G by ring]
    _ ≤ (32^32)^n * ((64*8^n)^16 * 2^n) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left ref 16))
    _ = 8^32 * (32^32 * 8^16 * 2)^n := by
      rw [mul_pow, mul_pow (_ * _) 2 n, mul_pow (32^32), ← pow_mul 8, mul_comm n,
        pow_mul 8, show (64:ℕ)^16 = 8^32 by decide]
      ring
    _ ≤ 8^32 * (93^32)^n :=
      Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide) n)
    _ = _ := by rw [mul_pow 8, ← pow_mul, ← pow_mul, mul_comm n]

/-- d is a suffix cost difference, assumed nonnegative at every date. -/
structure Rival (g h A d : ℕ → ℕ) (t q : ℕ) : Prop where
  balance : ∀ j < q, h j + d (j+1) = g j + d j
  step : ∀ j < q, 3*A j = t + 2^(h j)*A (j+1)
  last : A q ≤ 7*t

lemma balance (r : Rival g h A d t q) (lim : i+n ≤ q) :
    total h i n + d (i+n) = total g i n + d i := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    have e := r.balance (i+n) (by omega)
    have e' := ih (by omega)
    rw [total, total, ← Nat.add_assoc]
    omega

def Low (d : ℕ → ℕ) (i q : ℕ) :=
  ∀ j ≤ q, 32*d i + i ≤ 32*d j + j

lemma decay (ref : Reference g B t q) (r : Rival g h A d t q)
    (low : Low d i q) (lim : i+n ≤ q) :
    32^n * 2^(total h i n) ≤ 8 * 93^n := by
  have e := balance r lim
  have e' := low (i+n) lim
  exact scaled_decay (interval ref lim) (by omega)

/-- Bound (5), with a geometric majorant 31/32. -/
lemma offset (ref : Reference g B t q) (r : Rival g h A d t q)
    (low : Low d i q) (lim : i ≤ q) : 3*A i ≤ 256*t := by
  have aux : ∀ n ≤ q-i, 3*(32^n * 2^total h i n)*A (i+n) ≤ 256*93^n*t := by
    intro n hn
    induction hn using Nat.decreasingInduction with
    | self =>
      rw [Nat.add_sub_of_le lim]
      have bd := decay ref r low (show i+(q-i) ≤ q by omega)
      have lt := Nat.mul_le_mul (Nat.mul_le_mul_left 3 bd) r.last
      nlinarith [Nat.zero_le (93^(q-i) * t)]
    | of_succ k hk ih =>
      have bd := Nat.mul_le_mul_right t (decay ref r low (show i+k ≤ q by omega))
      have e := congrArg (fun x => (32^k * 2^total h i k) * x)
        (r.step (i+k) (by omega))
      rw [pow_succ 32, total, pow_add, pow_succ 93, ← Nat.add_assoc i] at ih
      nlinarith only [bd,e,ih]
  simpa [total] using aux 0 (by omega)

/-- The time and the lag are bounded independently of the meeting time q.
All earlier reversed prefixes have strictly positive excess. -/
theorem cut (ref : Reference g B t q) (r : Rival g h A d t q) :
    ∃ i ≤ q, i ≤ 32*d 0 ∧ d i ≤ d 0 ∧ 3*A i ≤ 256*t ∧
      ∀ j < i, total g j (i-j) < total h j (i-j) := by
  obtain ⟨i,hi,m⟩ := Finset.exists_min_image (Finset.range (q+1))
    (fun j => 32*d j+j) ⟨0,Finset.mem_range.mpr (by omega)⟩
  have L : Low d i q := fun j hj => m j (Finset.mem_range.mpr (by omega))
  have e := L 0 (by omega)
  have li : i ≤ q := by have := Finset.mem_range.mp hi; omega
  refine ⟨i,li,by omega,by omega,offset ref r L li,?_⟩
  intro j hj
  have p := balance r (show j+(i-j) ≤ q by omega)
  rw [Nat.add_sub_of_le hj.le] at p
  have := L j (by omega)
  omega

#print axioms MeetingCut.cut
end MeetingCut
