import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
The deterministic affine identities of PERIODS and ENDPOINTS.
A block is a nonempty word repeated a positive number of times.
Centers are given as integers with one common nonzero denominator.
-/

namespace ParityBlocks

def bit (x : ℤ) : ℕ := (x % 2).toNat

def T (x : ℤ) : ℤ := (3^bit x * x + (bit x : ℤ)) / 2

theorem step (x : ℤ) : 2 * T x = 3^bit x * x + (bit x : ℤ) := by
  have h : bit x = 0 ∨ bit x = 1 := by unfold bit; omega
  unfold T
  rcases h with h|h <;> rw [h] <;> norm_num <;> unfold bit at h <;> omega

abbrev Word := List ℕ

def plays (x : ℤ) : Word → Prop
  | [] => True
  | a :: w => bit x = a ∧ plays (T x) w

def endWord (x : ℤ) : Word → ℤ
  | [] => x
  | _ :: w => endWord (T x) w

def ones : Word → ℕ
  | [] => 0
  | a :: w => a + ones w

def carry : Word → ℤ
  | [] => 0
  | a :: w => 3^ones w * (a : ℤ) + 2 * carry w

theorem affine {x : ℤ} {w : Word} (p : plays x w) :
    2^w.length * endWord x w = 3^ones w * x + carry w := by
  induction w generalizing x with
  | nil => simp [endWord, ones, carry]
  | cons a w ih =>
    obtain ⟨ha,pw⟩ := p
    have s := step x
    rw [ha] at s
    rw [endWord, List.length_cons, pow_succ, ones, pow_add, carry]
    linear_combination 2 * ih pw + 3^ones w * s

def centered (D z : ℤ) (w : Word) : Prop :=
  ((2:ℤ)^w.length - 3^ones w) * z = D * carry w

theorem oneCopy {D z x : ℤ} {w : Word} (c : centered D z w) (p : plays x w) :
    2^w.length * (D * endWord x w - z) = 3^ones w * (D*x - z) := by
  unfold centered at c
  linear_combination D * affine p - c

def copies (x : ℤ) (w : Word) : ℕ → Prop
  | 0 => True
  | h+1 => plays x w ∧ copies (endWord x w) w h

def repeatWord (x : ℤ) (w : Word) : ℕ → ℤ
  | 0 => x
  | h+1 => repeatWord (endWord x w) w h

theorem power {D z x : ℤ} {w : Word} {h : ℕ}
    (c : centered D z w) (p : copies x w h) :
    2^(w.length*h) * (D * repeatWord x w h - z) =
      3^(ones w*h) * (D*x - z) := by
  induction h generalizing x with
  | zero => simp [repeatWord]
  | succ h ih =>
    obtain ⟨px,ph⟩ := p
    rw [repeatWord, Nat.mul_succ, Nat.mul_succ, pow_add, pow_add]
    linear_combination 2^w.length * ih ph + 3^(ones w*h) * oneCopy c px

structure Block where
  w : Word
  nonempty : w ≠ []
  h : ℕ
  pos : 0 < h
  z : ℤ

def Block.n (b : Block) := b.w.length * b.h
def Block.q (b : Block) := ones b.w * b.h
def Block.out (b : Block) (x : ℤ) := repeatWord x b.w b.h

def total : List Block → ℕ
  | [] => 0
  | b :: bs => b.n + total bs

def grade : List Block → ℕ
  | [] => 0
  | b :: bs => b.q + grade bs

def travel (x : ℤ) : List Block → ℤ
  | [] => x
  | b :: bs => travel (b.out x) bs

def last (z : ℤ) : List Block → ℤ
  | [] => z
  | b :: bs => last b.z bs

def valid (D x : ℤ) : List Block → Prop
  | [] => True
  | b :: bs => (centered D b.z b.w ∧ copies x b.w b.h) ∧ valid D (b.out x) bs

/-- The sum of scaled center jumps, with all powers of three cleared. -/
def jumps (z : ℤ) : List Block → ℤ
  | [] => 0
  | b :: bs => 3^(b.q + grade bs) * (z - b.z) + 2^b.n * jumps b.z bs

def lhs (D x z : ℤ) (bs : List Block) : ℤ :=
  3^grade bs * (D*x - z) + jumps z bs

theorem telescope {D x : ℤ} {bs : List Block} (p : valid D x bs) (z : ℤ) :
    lhs D x z bs = 2^total bs * (D * travel x bs - last z bs) := by
  induction bs generalizing x z with
  | nil => simp [lhs, grade, jumps, total, travel, last]
  | cons b bs ih =>
    obtain ⟨⟨c,pb⟩,ps⟩ := p
    have h := ih ps b.z
    have g : 2^b.n * (D * b.out x - b.z) = 3^b.q * (D*x - b.z) := power c pb
    unfold lhs at *
    rw [grade, jumps, total, travel, last, pow_add, pow_add]
    linear_combination 2^b.n * h - 3^grade bs * g
theorem lastSnoc (as' : List Block) (b : Block) (z : ℤ) :
    last z (as' ++ [b]) = b.z := by
  induction as' generalizing z with
  | nil => rfl
  | cons a as' ih => exact ih a.z

theorem travelSnoc (as' : List Block) (b : Block) (x : ℤ) :
    travel x (as' ++ [b]) = b.out (travel x as') := by
  induction as' generalizing x with
  | nil => rfl
  | cons a as' ih => exact ih (a.out x)

theorem takeBlock {D x : ℤ} {as' bs : List Block} {b : Block}
    (p : valid D x (as' ++ b :: bs)) :
    valid D x (as' ++ [b]) ∧ centered D b.z b.w ∧ copies (travel x as') b.w b.h := by
  induction as' generalizing x with
  | nil =>
    obtain ⟨h,_⟩ := p
    exact ⟨⟨h,trivial⟩,h⟩
  | cons a as' ih =>
    obtain ⟨ha,ps⟩ := p
    obtain ⟨hp,h⟩ := ih ps
    exact ⟨⟨ha,hp⟩,h⟩

theorem first {x : ℤ} {b : Block} (p : copies x b.w b.h) : plays x b.w := by
  have hn := b.pos
  cases he : b.h with
  | zero => omega
  | succ h =>
    rw [he] at p
    exact p.1

/-- A zero prefix forces a return already at the end of the first copy. -/
theorem zeroPrefix {D x z : ℤ} {as' bs : List Block} {b : Block}
    (hd : D ≠ 0) (p : valid D x (as' ++ b :: bs))
    (hz : lhs D x z (as' ++ [b]) = 0) :
    endWord (travel x as') b.w = travel x as' := by
  obtain ⟨hp,c,pb⟩ := takeBlock p
  rw [telescope hp, lastSnoc, travelSnoc] at hz
  have hy : D * b.out (travel x as') - b.z = 0 :=
    (mul_eq_zero.mp hz).resolve_left (pow_ne_zero _ (by decide))
  have g : 2^b.n * (D * b.out (travel x as') - b.z) =
      3^b.q * (D * travel x as' - b.z) := power c pb
  rw [hy, mul_zero] at g
  have hx := (mul_eq_zero.mp g.symm).resolve_left (pow_ne_zero _ (by decide))
  have u := oneCopy c (first (b := b) pb)
  rw [hx, mul_zero] at u
  have hf := (mul_eq_zero.mp u).resolve_left (pow_ne_zero _ (by decide))
  exact Int.eq_of_mul_eq_mul_left hd ((sub_eq_zero.mp hf).trans (sub_eq_zero.mp hx).symm)

#print axioms telescope
#print axioms zeroPrefix

end ParityBlocks
