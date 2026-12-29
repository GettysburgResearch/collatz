import Std

/-!
Cap-three words. Each step is a block of k multiplications followed by
one exact division. This module does not use a table or any computation
axiom. The last theorem checks a bounded representation by peeling
blocks from the front.
-/
namespace CapThree
set_option autoImplicit false
set_option maxHeartbeats 1000000

inductive Path : Nat → Nat → Prop where
  | refl (x) : Path x x
  | step {x y z k : Nat} : k ≤ 3 → 4*y + 1 = 3^k * (2*x+1) → Path y z → Path x z

theorem Path.trans {x y z} (h : Path x y) (g : Path y z) : Path x z := by
  induction h with
  | refl => exact g
  | step hk he _ ih => exact .step hk he (ih g)

theorem Path.single {x y k : Nat} (hk : k ≤ 3) (he : 4*y+1 = 3^k*(2*x+1)) :
    Path x y := .step hk he (.refl _)

-- The two final indices count raw multiplications and divisions.
inductive Timed : Nat → Nat → Nat → Nat → Prop where
  | refl (x) : Timed x x 0 0
  | step {x y z k a b : Nat} : k ≤ 3 → 4*y + 1 = 3^k * (2*x+1) →
      Timed y z a b → Timed x z (a+k) (b+1)

theorem Timed.forget {x y a b} (h : Timed x y a b) : Path x y := by
  induction h with
  | refl => exact .refl _
  | step hk he _ ih => exact .step hk he ih

theorem Timed.snoc {x y z k a b} (h : Timed x y a b) (hk : k ≤ 3)
    (he : 4*z+1 = 3^k*(2*y+1)) : Timed x z (a+k) (b+1) := by
  induction h with
  | refl => exact .step hk he (.refl _)
  | @step x w y i a b hi hw _ ih =>
    rw [Nat.add_right_comm a i k]
    exact .step hi hw (ih he)

theorem Timed.prefix {x y z k a b : Nat} (hk : k ≤ 3) (hle : k ≤ a)
    (he : 4*y + 1 = 3^k * (2*x+1)) (h : Timed y z (a-k) b) :
    Timed x z a (b+1) := by
  simpa only [Nat.sub_add_cancel hle] using Timed.step hk he h

def every (f : Nat → Bool) : Nat → Bool
  | 0 => true
  | n+1 => f n && every f n

theorem takeAll {f : Nat → Bool} {n i : Nat} (h : every f n = true) (hi : i<n) :
    f i = true := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [every, Bool.and_eq_true] at h
    by_cases he : i = n
    · exact he.symm ▸ h.1
    exact ih h.2 (by omega)

def anyN (f : Nat → Bool) : Nat → Bool
  | 0 => false
  | n+1 => f n || anyN f n

theorem pick {f : Nat → Bool} {n : Nat} (h : anyN f n = true) :
    ∃ i, i<n ∧ f i = true := by
  induction n with
  | zero => contradiction
  | succ n ih =>
    simp only [anyN, Bool.or_eq_true] at h
    rcases h with h | h
    · exact ⟨n, by omega, h⟩
    obtain ⟨i,hi,hf⟩ := ih h
    exact ⟨i, by omega, hf⟩

theorem oddPow (a : Nat) : 3^a % 2 = 1 := by
  induction a with
  | zero => decide
  | succ a ih => rw [Nat.pow_succ]; omega

-- e stands for C + 1, so even the word of all divisions is represented.
def fits (a : Nat) (b e : Nat) : Bool :=
  match b with
  | 0 => a == 0 && e == 0
  | b+1 => anyN (fun k =>
      let p := 3^(a-k)
      let w := (e+1-p)/2
      k ≤ a && e+1 == 2*w+p && fits (a-k) b w) 4

theorem fits_even {a b e : Nat} (h : fits a b e = true) : e%2=0 := by
  cases b with
  | zero => simp [fits] at h; omega
  | succ b =>
    rw [fits] at h
    obtain ⟨k,_,hs⟩ := pick h
    dsimp only at hs
    simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hs
    have := oddPow (a-k)
    omega

theorem fits_sound {a b e x y : Nat} (h : fits a b e = true)
    (he : 2^(b+1)*y + 1 = 3^a*(2*x+1) + e) : Timed x y a b := by
  induction b generalizing a e x with
  | zero =>
    simp [fits] at h
    rw [h.1, h.2] at he
    have : x=y := by simp at he; omega
    rw [this, h.1]
    exact .refl _
  | succ b ih =>
    rw [fits] at h
    obtain ⟨k,hk,hs⟩ := pick h
    dsimp only at hs
    simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hs
    let p := 3^(a-k)
    let w := (e+1-p)/2
    let R := 3^k * (2*x+1)
    have hw : e+1=2*w+p := hs.1.2
    have hp : 3^a = p*3^k := by
      unfold p
      rw [← Nat.pow_add, Nat.sub_add_cancel hs.1.1]
    rw [hp,Nat.mul_assoc, Nat.pow_succ _ (b+1)] at he
    change 2^(b+1)*2*y+1 = p*R+e at he
    have hodd : R%2=1 := by
      unfold R
      rw [Nat.mul_mod, oddPow]; omega
    let z := R/2
    have hz : R=2*z+1 := by omega
    have H : 2^(b+1)*y+1=p*z+p+w := by
      rw [hz,Nat.mul_add, Nat.mul_one, Nat.mul_left_comm p 2,
        Nat.mul_right_comm (2^(b+1)) 2 y] at he
      omega
    have hz2 : z%2=0 := by
      have hwe : w%2=0 := fits_even hs.2
      have hpo : p%2=1 := oddPow (a-k)
      have hmod : p*z %2 = z%2 := by rw [Nat.mul_mod,hpo]; omega
      rw [Nat.pow_succ, Nat.mul_right_comm (2^b) 2 y] at H
      omega
    have hze : 2*(z/2)=z := by omega
    exact .prefix (k:=k) (y:=z/2) (by omega) hs.1.1 (by change 4*(z/2)+1 = R; omega)
      (ih hs.2 (by
        change 2^(b+1)*y+1=p*(2*(z/2)+1)+w
        rw [hze, Nat.mul_add, Nat.mul_one]
        exact H))
end CapThree
